C     Fortran subroutine to calculate dot product of two vectors
      SUBROUTINE DOT_PRODUCT_VEC(A, B, N, RESULT)
C
C     Calculate the dot product of two vectors A and B of length N
C
      INTEGER N
      REAL A(N), B(N)
      REAL RESULT
C
      INTEGER I
C
C     Initialize result to zero
      RESULT = 0.0
C
C     Calculate dot product
      DO I = 1, N
        RESULT = RESULT + A(I) * B(I)
      END DO
C
      RETURN
      END