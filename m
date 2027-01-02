Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885392;
	b=oeMAwYVaAZrjckCtM1tCwFhixZd1t/+5/PEXc6dXBNlxBQs6FG94mKVZbT1GuXcToBpG
	 2tGT0Piivcw1VQxA0aew3shsJvfcmrJXC8fHsDBIM3LCTOay9ytF9SJC6YJXSXqJlK7+N
	 zH3u6mftj96sXYhdRzg878Z/ZZFR3wWJiQKpi6M0i4A49V6GRgVpDd8QTWvqu4WPNQegc
	 6AOLG0Oji0vBTPwu2FYAQATdkCSVXBpk/p9eFaMl/4UgEZ3+W/weOrEvkDqzo9Q2WuqLR
	 RnTGzCLs4qeuDHXq2CqgiOwORrQ/zdG95mwfHo+0yXFsu73VllRzI+y+UGqjpiBZayg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885392;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=alQTCM6LGP0bgbSyb4D/WZTwWkUkLk+CT17tkYRhL/Q=;
	b=BUy4+LVloXcIyloBO//0PxIdEu70ypvSe9ZxIAUcJvyyDp6Td56ckUKAD3QYuXvA0XNE
	 xJzGc0NYQV7dGrbTM00GWJnKGDHiYmpRlPMc5EMsDMH7K24AIm7YAwEFfGoENEQmrj2OL
	 dOvfLuAoxfLQJOd8Q0Ap6rW3nRX0BjPwYCF8LDbSNP6S78EXikYDNk2zLN7nThhKyeAKE
	 EqTBaoXkr61glVSnJwOT2Hib5AedEpmHYl8phbQ3fxV7G4x+T6oeNcJLYYimQhvCHcfrI
	 iO63dZ8DOklkeZ4XL/Ccqx2QIBRfa+gXUJ3lhvCPfurpZMdikXzFMMvUrhBQtwuVJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TBR+EaaZ;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E53D606A683;
	Sat,  2 Jan 2027 10:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E53D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TBR+EaaZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798885390; x=1830421390;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=alQTCM6LGP0bgbSyb4D/WZTwWkUkLk+CT17tkYRhL/Q=;
  b=TBR+EaaZfCPs4oj68mLjsYvlEsrreHs51WQsLzAtH6AgPDvsqLHUVB7W
   tnYv7fBaYyVNTc+wLGEUcBfQxn048Adi6BRyEYL2MqcTjKxX+kz0253iA
   AFIu/1s3wWjBlloNzW+DxGYJy9lLn6M78lfHZOuuIOi+IVfEp9We4XdWp
   NXpk8iGxMGnyDwFHR5+SduY2Ie0b8rPpWtgfqxiJBlqA8NQYMajIbBH5A
   FTdvwwWsP0ZMFFYB8OkJvteu8dV+0PLn2E5tLsD5+SqkCM/3NNfHk7Rhn
   epaC2kLpWYlpLUtE/Y1PgMsuvtpJM/WUnv8V/jU9+5TsckJ53l59mt5WW
   A==;
X-CSE-ConnectionGUID: hQ9db7Z9T46u33bYVrPl0g==
X-CSE-MsgGUID: wUrGfNlrQAaKpbZSw6CEag==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7641367"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7641367"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:23:10 -0800
X-CSE-ConnectionGUID: S0ioz70sThqR+aTO0MMP1A==
X-CSE-MsgGUID: 36npvZ7FS2CglNgI7QmghA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21891167"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 02 Jan 2027 02:23:09 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjwGQ-000000001EP-0FZ1;
	Sat, 02 Jan 2027 10:23:06 +0000
Date: Sat, 2 Jan 2027 11:23:03 +0100
From: kernel test robot <lkp@intel.com>
To: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>,
	jack@suse.cz, amir73il@gmail.com
Cc: oe-kbuild-all@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fanotify: replace access_waitq with
 wait_var_event_state and hash access_list
Message-ID: <20270102112217.Pct6vPzZ-lkp@intel.com>
References: <20270101-fanotify-perm-scale-v2-1-9bd268cb6cca@gmail.com>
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
In-Reply-To: <20270101-fanotify-perm-scale-v2-1-9bd268cb6cca@gmail.com>

Hi Fedor,

kernel test robot noticed the following build errors:

[auto build test ERROR on 4282ca8931bb8199f569bb2bb46752b22b6b31f4]

url:    https://github.com/intel-lab-lkp/linux/commits/Fedor-Truntsev-via-B4-Relay/fanotify-replace-access_waitq-with-wait_var_event_state-and-hash-access_list/20270101-224209
base:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
patch link:    https://lore.kernel.org/r/20270101-fanotify-perm-scale-v2-1-9bd268cb6cca%40gmail.com
patch subject: [PATCH v2] fanotify: replace access_waitq with wait_var_event_state and hash access_list
config: openrisc-defconfig (https://download.01.org/0day-ci/archive/20270102/20270102112217.Pct6vPzZ-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102112217.Pct6vPzZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102112217.Pct6vPzZ-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from fs/notify/fdinfo.c:17:
   fs/notify/fanotify/fanotify.h: In function 'fanotify_access_hash_bucket':
>> fs/notify/fanotify/fanotify.h:529:24: error: 'struct fsnotify_group' has no member named 'fanotify_data'; did you mean 'inotify_data'?
     529 |         return &group->fanotify_data.access_hash[fd &
         |                        ^~~~~~~~~~~~~
         |                        inotify_data


vim +529 fs/notify/fanotify/fanotify.h

   525	
   526	static inline struct hlist_head *
   527	fanotify_access_hash_bucket(struct fsnotify_group *group, int fd)
   528	{
 > 529		return &group->fanotify_data.access_hash[fd &
   530							 FANOTIFY_ACCESS_HTABLE_MASK];
   531	}
   532	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
