Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993072;
	b=1vMRl7B7dzshW/Wiin1R3NA3XRQ4HerLnpzNeqCieMYmDf+4HShl8j0H9zjVWYnfS/3A
	 5EiQD9y2gmoHwF+6os7EFT5wdY2zDHeGCFvsoG1I3xNNzjYwrr9OntNgLaKuuMBM3BBVA
	 iGtK8y+f0Ha+FiXBGEvIKqEbrg9blRVha6pR3F3IeMn6SEyPgDKorwyc9yVKC4JvNyDcL
	 Zh5EYIN3fmOpFHE6iT3xQIPm6ulRuu8Uv7e7ZS6jJZpTG1WgBkaCaEN2lfJa7uVy9aor2
	 pLOYM4Jkpa2l0Ylp5bUrf6yPJPsZkQZm7CQ4mgidlj5Pwlls32xANv22XUXQEfupLEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993072;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=V1s3JEc5TbfvuGwVoU4Hdf+Q8oPN18FDPGjx5bp4OD4=;
	b=zgqxmlzR5xkFadW1Vf9Ka9fOORaGXmi/D7OWAxAncipEf6wpujc4o+XagJJZ2t82lGJ4
	 VGeGSDyqZDuLeoEIHcNmi2TGMA30ggn7z47N7TqtZGe+Nsl5LrbKvmCXek0BbobiCvF8U
	 I7qiVTm9WgfV0Of2nfgddLNgnFZ8A90XRuaRDfLb7M1r5EMj8Mb+tlrDm7YGfB+tavXE4
	 ydj/iZlr6y5YkRLx/0wi+boJNIHle/nnrEdMc9dnhRx7nlYhWzVJpnrhIqpO4gQz/bm5j
	 guWdyEIlIEm0priyxJTlpt5apvSs1nUnfu/GLgVG/FDkBcVkeSAtqtJi/Uie0XbWkSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Olz25HiC;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66C1606A333;
	Wed, 23 Dec 2026 02:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66C1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Olz25HiC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797993073; x=1829529073;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=V1s3JEc5TbfvuGwVoU4Hdf+Q8oPN18FDPGjx5bp4OD4=;
  b=Olz25HiC2ZdDeZQocR8SyL6wGxqcODhTnW114YAIosCetm8ikNNcGOB3
   mEppZvXfmRxu/6CQZ2j+5fB9hVZ2IAKzjp22NrHnSuCA0kmZneqDdreB2
   7TzE8jQ5tEIIe0UyCRa8Qdx4eM+vdz9Awxg3owERSl88JlJATcVWMMCwg
   FFWy0zUDZwfsaNG3e+ysgeY3w0TjQy/Xr9Wxgign8mwKtcaYcDZDzc6y2
   tKU1KP31UMC/glK77uKEBXW4c7aECXclXf6QvL8Ht/i+QkE7kjnM1kBqP
   yzmrJXB0jJukO8jzadd+D/ut+VwwUT2fJlwYgeGWNK6sesyM2Qhqk5Y0+
   Q==;
X-CSE-ConnectionGUID: KtE+VWr4TpqDfIisjDXNHw==
X-CSE-MsgGUID: 5/dSPn2cQzaPMxLvNZYjNg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6968787"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6968787"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:31:12 -0800
X-CSE-ConnectionGUID: d53OcLpsSMuYxTt45k/5Nw==
X-CSE-MsgGUID: L6FQEiOrRGmIcu+TdSIU8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="20843308"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 22 Dec 2026 18:31:09 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgC8A-000000005J0-2gvx;
	Wed, 23 Dec 2026 02:31:06 +0000
Date: Wed, 23 Dec 2026 10:30:36 +0800
From: kernel test robot <lkp@intel.com>
To: soovwv <soovwv@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	soovwv <soovwv@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid
 namespace
Message-ID: <20261223102019.SUy93zSk-lkp@intel.com>
References: <20261222145312.54636-1-soovwv@gmail.com>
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
In-Reply-To: <20261222145312.54636-1-soovwv@gmail.com>

Hi soovwv,

kernel test robot noticed the following build errors:

[auto build test ERROR on linux-review/Jiwoo-Kim/pidfd-restrict-pidfd_getfd-to-the-caller-s-pid-namespace/20261118-002332]

url:    https://github.com/intel-lab-lkp/linux/commits/soovwv/nsproxy-restrict-setns-via-pidfd-to-the-caller-s-pid-namespace/20261222-235312
base:   https://github.com/intel-lab-lkp/linux Jiwoo-Kim/pidfd-restrict-pidfd_getfd-to-the-caller-s-pid-namespace/20261118-002332
patch link:    https://lore.kernel.org/r/20261222145312.54636-1-soovwv%40gmail.com
patch subject: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261223/20261223102019.SUy93zSk-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223102019.SUy93zSk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223102019.SUy93zSk-lkp@intel.com/

All errors (new ones prefixed by >>):

   kernel/nsproxy.c: In function 'validate_nsset':
>> kernel/nsproxy.c:413:14: error: implicit declaration of function 'pid_in_current_pidns' [-Werror=implicit-function-declaration]
     413 |         if (!pid_in_current_pidns(pid))
         |              ^~~~~~~~~~~~~~~~~~~~
   cc1: some warnings being treated as errors


vim +/pid_in_current_pidns +413 kernel/nsproxy.c

   396	
   397	/*
   398	 * This is the inverse operation to unshare().
   399	 * Ordering is equivalent to the standard ordering used everywhere else
   400	 * during unshare and process creation. The switch to the new set of
   401	 * namespaces occurs at the point of no return after installation of
   402	 * all requested namespaces was successful in commit_nsset().
   403	 */
   404	static int validate_nsset(struct nsset *nsset, struct pid *pid)
   405	{
   406		int ret = 0;
   407		unsigned flags = nsset->flags;
   408		struct user_namespace *user_ns = NULL;
   409		struct pid_namespace *pid_ns = NULL;
   410		struct nsproxy *nsp;
   411		struct task_struct *tsk;
   412	
 > 413		if (!pid_in_current_pidns(pid))
   414			return -EREMOTE;
   415	
   416		/* Take a "snapshot" of the target task's namespaces. */
   417		rcu_read_lock();
   418		tsk = pid_task(pid, PIDTYPE_PID);
   419		if (!tsk) {
   420			rcu_read_unlock();
   421			return -ESRCH;
   422		}
   423	
   424		if (!ptrace_may_access(tsk, PTRACE_MODE_READ_REALCREDS)) {
   425			rcu_read_unlock();
   426			return -EPERM;
   427		}
   428	
   429		task_lock(tsk);
   430		nsp = tsk->nsproxy;
   431		if (nsp)
   432			get_nsproxy(nsp);
   433		task_unlock(tsk);
   434		if (!nsp) {
   435			rcu_read_unlock();
   436			return -ESRCH;
   437		}
   438	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
