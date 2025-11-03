C     Fortran subprogram to calculate the dot product of two vectors
      SUBROUTINE DOT_PRODUCT(VEC1, VEC2, N, RESULT)
C
      IMPLICIT NONE
C
C     Input parameters
      INTEGER N
      REAL VEC1(N), VEC2(N)
      REAL RESULT
C
C     Local variables
      INTEGER I
C
C     Initialize result
      RESULT = 0.0
C
C     Calculate dot product
      DO 10 I = 1, N
         RESULT = RESULT + VEC1(I) * VEC2(I)
   10 CONTINUE
C
      RETURN
      END
C
C     Example program to test the subroutine
      PROGRAM TEST_DOT_PRODUCT
C
      IMPLICIT NONE
C
      INTEGER, PARAMETER :: N = 3
      REAL VECTOR1(N)
      REAL VECTOR2(N)
      REAL RESULT
      INTEGER I
C
C     Initialize vectors
      VECTOR1(1) = 1.0
      VECTOR1(2) = 2.0
      VECTOR1(3) = 3.0
      VECTOR2(1) = 4.0
      VECTOR2(2) = 5.0
      VECTOR2(3) = 6.0
C
      CALL DOT_PRODUCT(VECTOR1, VECTOR2, N, RESULT)
C
      WRITE(*,*) 'Dot product result:', RESULT
C
      STOP
      END