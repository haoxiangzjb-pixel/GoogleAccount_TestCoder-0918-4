! Fortran subprogram to calculate the dot product of two vectors
      subroutine calculate_dot_product(vector_a, vector_b, n, result)
      implicit none
      
      ! Input parameters
      integer, intent(in) :: n                    ! Size of the vectors
      real, intent(in) :: vector_a(n)            ! First vector
      real, intent(in) :: vector_b(n)            ! Second vector
      real, intent(out) :: result                ! Result of the dot product
      
      ! Local variables
      integer :: i
      real :: sum
      
      ! Initialize sum
      sum = 0.0
      
      ! Calculate the dot product
      do i = 1, n
         sum = sum + vector_a(i) * vector_b(i)
      end do
      
      ! Assign the result
      result = sum
      
      end subroutine calculate_dot_product

! Example program to demonstrate the usage of the subroutine
      program test_dot_product
      implicit none
      
      integer, parameter :: n = 5
      real :: vector_a(n) = [1.0, 2.0, 3.0, 4.0, 5.0]
      real :: vector_b(n) = [2.0, 3.0, 4.0, 5.0, 6.0]
      real :: dot_product_result
      
      call calculate_dot_product(vector_a, vector_b, n, dot_product_result)
      
      print *, 'Vector A: ', vector_a
      print *, 'Vector B: ', vector_b
      print *, 'Dot Product: ', dot_product_result
      
      end program test_dot_product