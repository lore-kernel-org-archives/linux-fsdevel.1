Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797819443;
	b=IvwTnxe61YftPDDqF+xkzxIuqIJPC4zQ5PdgCp907AY4TOEa9zdw5tw8tdZRTVD1zpgs
	 5L6TXFXFmcOnW3pTW+VLQ7g+vXEqRGBW0ZQmMC+flnJSPRHgI7vyBxpKFuPIpnKXRVO6M
	 tjP39bEvE7LkDIhbQmUMGB0CHLka/AAevJHzheBjeIQlmCnLog9aVe6ZL+LBr0WgwFiUg
	 pnPJd8l8LwlTmOjSpxt5Fv/MnaUjVR0cPcXe2ksupKZqv9Amasvbor0WepGUw4XdJsJhZ
	 Tqd3vlMt2aJv5MYDT1D3leu3u0fIlTBtpsft70fKagOyqfR+CoQDgOPmvLQxKkeNQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797819443;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=feVEmQRo/wVt0ODdg4lZOZc0bUXsJnMmiJOqiIoecug=;
	b=ZUVEeha5G6tAmjMhO25+kpBQMtUKysJ3oEflqwdlMEhC4RMab1WfKX8KqD+y2XKrFjYW
	 TuVj3rfAkQbYA7dcykQynDCla7z4cuiwUSwdrG8x7GX8+9NSybkmmAoYzoWrhzYAq9VbB
	 ZkTHB50JhExL6gaNOKB5i+cpebbNtXQOET+/TwTPN+hEcCXNLMiFCppdx24e5LXjwQghc
	 dS83vIl9cu3UYH0kmmMGwoSyJ6rmWBl8NbTRajKxiwO6a32AAW3Cur6Ep7EcKz83pMpiX
	 ZHGyyySObf+uDVGsyAHPksJOQ2T8ZU3GrgF4L6VBgoT6eX6TelncVJJzL4o5m0U5a5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CGlJpU9A;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A7D606A332
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 02:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A7D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CGlJpU9A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797819442; x=1829355442;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=feVEmQRo/wVt0ODdg4lZOZc0bUXsJnMmiJOqiIoecug=;
  b=CGlJpU9AI5uCbG+7dkzqRPSliZbZLrPEh99bJ54jovlKbg+pIwdDsJJT
   f/HE1jQ35KBnJhmbcWKCes7niwkh/LpnplGwNjn69BQW87djGDHWV+f6r
   2nY2zSC8UO0VrkycLxm2ZbzDuRZsevsrH2k/lTy9k3NJJed2hH1W21srA
   ur0T5gQbFYZur4dwy8Jz2jAhh2zZeOC4vUiwIVkQYtK2fNjwPjeJag6dh
   rY/YSYmVtid8j2Tp2H+3xjOCqKYHWf18nPZYh2IXlq3koPrI2mCJCmws/
   FlzJQU6FpVSXdA3l+Qe9YAx4Lber9JMXqiMZFwd4s7q149FdaMocr+tyG
   A==;
X-CSE-ConnectionGUID: +IVadD0/QJydGDoZCCBkTQ==
X-CSE-MsgGUID: geDfbR9aTCuRvj0i9cDDLg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6942565"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6942565"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:17:22 -0800
X-CSE-ConnectionGUID: xyRdHZBnTyCh4m4awk9D4w==
X-CSE-MsgGUID: Lsy7naTGSGSlLiNlYxW/Dg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="10133861"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:17:21 -0800
Date: Mon, 21 Dec 2026 10:17:17 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, yi1.lai@intel.com
Subject: [axboe:nowait/eventfd] [eventfd]  15c6488186:
 will-it-scale.per_thread_ops 3.7% regression
Message-ID: <20261221092735.6f951e75-lkp@intel.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


Hello,

kernel test robot noticed a 3.7% regression of will-it-scale.per_thread_ops on:


commit: 15c6488186524d84295043ef969354daf65c9cd0 ("eventfd: convert write to write_iter") https://git.kernel.org/cgit/linux/kernel/git/axboe/linux.git nowait/eventfd

testcase: will-it-scale
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 224 threads 2 sockets Intel(R) Xeon(R) Platinum 8480CTDX (Sapphire Rapids) with 512G memory
parameters:

	nr_task: 100%
	mode: thread
	test: eventfd1
	cpufreq_governor: performance


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261221092735.6f951e75-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261221/20261221092735.6f951e75-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/mode/nr_task/rootfs/tbox_group/test/testcase:
  gcc-14/performance/x86_64-rhel-9.4/thread/100%/debian-13-x86_64-20250902.cgz/lkp-spr-2sp5/eventfd1/will-it-scale

commit: 
  a9ef294643 ("eventfd: convert write to write_iter")
  15c6488186 ("eventfd: convert write to write_iter")

a9ef294643b352fb 15c6488186524d84295043ef969
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
 5.412e+08            -3.7%   5.21e+08        will-it-scale.224.threads
   2416134            -3.7%    2325682        will-it-scale.per_thread_ops
 5.412e+08            -3.7%   5.21e+08        will-it-scale.workload


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


