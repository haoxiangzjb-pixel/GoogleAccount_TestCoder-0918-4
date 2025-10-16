! Fortran subroutine to calculate the dot product of two vectors
      subroutine vector_dot_product(vec1, vec2, n, result)
      implicit none
      
      ! Input parameters
      integer, intent(in) :: n                    ! Size of the vectors
      real, intent(in) :: vec1(n), vec2(n)       ! Input vectors
      
      ! Output parameter
      real, intent(out) :: result                ! Result of dot product
      
      ! Local variables
      integer :: i
      real :: sum
      
      ! Initialize sum
      sum = 0.0
      
      ! Calculate dot product
      do i = 1, n
         sum = sum + vec1(i) * vec2(i)
      end do
      
      ! Assign result
      result = sum
      
      end subroutine vector_dot_product

! Example program to test the subroutine
      program test_dot_product
      implicit none
      
      integer, parameter :: n = 3
      real :: vector1(n) = [1.0, 2.0, 3.0]
      real :: vector2(n) = [4.0, 5.0, 6.0]
      real :: dot_result
      
      ! Call the subroutine
      call vector_dot_product(vector1, vector2, n, dot_result)
      
      ! Print the result
      print *, 'Dot product result:', dot_result
      
      end program test_dot_product