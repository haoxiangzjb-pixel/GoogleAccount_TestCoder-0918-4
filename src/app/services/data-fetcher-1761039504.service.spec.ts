import { TestBed } from '@angular/core/testing';

import { DataFetcher1761039504Service } from './data-fetcher-1761039504.service';

describe('DataFetcher1761039504Service', () => {
  let service: DataFetcher1761039504Service;

  beforeEach(() => {
    TestBed.configureTestingModule({});
    service = TestBed.inject(DataFetcher1761039504Service);
  });

  it('should be created', () => {
    expect(service).toBeTruthy();
  });
});