Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435751;
	b=oL5PQw1A7JTbkSU3d6Ip7ZQY6A/F/vmS8VOBS0sdxdQ7DLxp3uazX9KOvBoZGsnLNOC0
	 sx6JrCIlDwjQa0arfAJcl4ix2mqnAOJnX3HqgwyslBxD5xSmpN2I6DTaLmFFSiHHM5ahF
	 em/tM8MPy4yqwcSRtbdRvA7SFDsM4+xDLwirhqEJqawhXN198EQsVoCOvwB1VnBKMWdrH
	 wyD2gdQrmo/wLYkLawa20hQ20gOxdiLbzBcREjwv0vVudt8ArTwu+XN80TCI2Fhfw1k1D
	 M1rMdIKLwj9IX+CqIq1svCs65AWxK17VB/DJtNkmOVUJLwAShrLYQ5+bZwdfRgyaH1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435751;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=m1s1znj7pFApgve5oAXZW5fz/2L7IOVu3LY9XejhKg8=;
	b=uQuM0CAcIZTC+aA9FoBR1oRNhH23emfHS3Ozwpp7gItnNFhIC5CRjq7nKlQmvhe8zbcy
	 7fETUa3qXAvfqNjCxBWg1rC5Nv1/uu5cBvEqZmV8a8x+nENq1jrPLVZhc/f/iR5uMvyKm
	 BprL5BjikcgqhsVg0RtCd6fgJDPKAG/3+eP13YwQho2XyJu1lAQFLeOvU4z4KNZesUs1Y
	 MGyu0zpdgHKLIQkVQbbCtSkOoF6lYDutXJjIIFDX6xJPOYFS3qrgGltDzClyOaGy+mp87
	 ySXWASCjMOTMF9U+HJ70f3XazrDlVLb1emApCIdPAjfOdITRQCI82BeLktLOw51h0ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="e/FES1G7";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39B5606A682;
	Mon, 28 Dec 2026 05:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39B5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e/FES1G7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798435751; x=1829971751;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=m1s1znj7pFApgve5oAXZW5fz/2L7IOVu3LY9XejhKg8=;
  b=e/FES1G7lxrQyv0NU5TnQdRFyZR57/CrGsDNSH2cCnNmdxyMwGLtZ0T+
   lL1/mXLqptAusVfyTGvp5LByvGaFvaCUsQIuK+5CsWw6lfdlKK0ueZuO5
   sodc8yrFE0cVC1zzWmYQeoID0SarFVb60El4arERdkIM1otSLFRQX9AwR
   PHEqfvv5INNUj/Y8qcSwzLISjmfw6L7vzbd19PeMSsFrtxIotRJwBO4Ak
   lVtceUnwhzKs9pPO/1v5BcHrBJL8XNuOiAa/2wuQLClQZ0/fzB3ZiZjtR
   4nPnj7MvOw8zZpwkeTuN5p713TofFY+KIfYrdhTAybAlawLrXRlDcXqDd
   g==;
X-CSE-ConnectionGUID: sWH5ShvmQEuT9G7gj0xZ0A==
X-CSE-MsgGUID: gxg7IoaPR7Scm8t0mL4GZw==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7271945"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7271945"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 21:29:10 -0800
X-CSE-ConnectionGUID: uxOlKhjYQLuJZlswlPHWAw==
X-CSE-MsgGUID: r1+iwWUVQ8GATe3l/rObCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20151813"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 21:29:04 -0800
Date: Mon, 28 Dec 2026 13:29:01 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
	yi1.lai@intel.com
Subject: [linus:master] [mm/vma]  e59c9a971a:  vm-scalability.throughput
 14.2% regression
Message-ID: <20261228114338.f135a93c-lkp@intel.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit



Hello,

kernel test robot noticed a 14.2% regression of vm-scalability.throughput on:


commit: e59c9a971a9f4924b54e8abad3f5395c389f3f0f ("mm/vma: make MAP_PRIVATE-mapped /dev/zero mappings truly anonymous") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

testcase: vm-scalability
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 512 threads 4 sockets Intel(R) Xeon(R) 6768P  CPU @ 2.4GHz (Granite Rapids) with 128G memory
parameters:

	runtime: 300s
	test: anon-r-rand-mt
	cpufreq_governor: performance


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261228114338.f135a93c-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261228/20261228114338.f135a93c-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/rootfs/runtime/tbox_group/test/testcase:
  gcc-14/performance/x86_64-rhel-9.4/debian-13-x86_64-20250902.cgz/300s/lkp-gnr-4sp2/anon-r-rand-mt/vm-scalability

commit: 
  fe73aa910e ("mm/vma: only permit MAP_PRIVATE /dev/zero to be mapped anonymous")
  e59c9a971a ("mm/vma: make MAP_PRIVATE-mapped /dev/zero mappings truly anonymous")

fe73aa910ea53ed5 e59c9a971a9f4924b54e8abad3f
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
    593545           -14.6%     506905        vm-scalability.median
 3.038e+08           -14.2%  2.608e+08        vm-scalability.throughput
     42639 ±  2%     +28.7%      54882 ±  8%  vm-scalability.time.involuntary_context_switches
     40776            +2.9%      41943        vm-scalability.time.percent_of_cpu_this_job_got
     56.87 ± 13%   +1906.2%       1140 ±  5%  vm-scalability.time.system_time
      7744            +3.2%       7989        vm-scalability.time.user_time
      2342 ±  7%     +29.4%       3030 ±  4%  vm-scalability.time.voluntary_context_switches


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

