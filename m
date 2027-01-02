Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885392;
	b=yv4xOwUiTELtu3LElytg98zzY2FVqcycpz8HthU0QtHXVNoslvq7vdNjB/eZMCULeEhL
	 DHDL9wKUgmfavTYgVYfrz7eC1H6sC9ZOZYgm9fNJZ4HEtQDfBI6mciHL73YwnL7RKalIn
	 rVT3esa6kF5TS1mTeziPV9CQZUcR+vX+L2Hf/RzVFMN8IcP/aFhr0+33c0vR2MGtqiDx/
	 AmcnjFJctRgglaSua0H2t3mSXMKJdeIyaFZkhKMQ3NNtKbrdxTDejeoufCqWDzdxWP6mJ
	 wuRhy/UOuZnHpHGJYf0oIlEzEu6ijlao7LHrh/gCmcK4eQQlkHRDJIhfQEt5FCd2lcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885392;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=25AzmixwUf39Q+w+fxJcsqwIJfWsMFDvMRyCEoImIYs=;
	b=WHpJkMYxyiTkUmwbEBWQ9ySJ/qyIMbApu3DNpQ86rxlOK1wGJHPvJkpnYXB6z/Ul5+E/
	 qK6CciLnmKvm6r2T0kp+zMXRZMJ6OHZtqWVTVyf9Cm8XWfwWfQX4Zg7p5alqOB8Q4sQb3
	 lWyxuopm8uJg0k7EnHDFlx9u9jFHWfEGmKHXCM9pvO9tZMi9P/p6MBrX/I2JcVJMnUip0
	 uMXDSEZ4VVWmA93EVA2+CXHsKD9vuZjLieG1XfsezgdubVXxzhB+B2U+Fc1gOHISc4qIz
	 Oqo6oV8VB3ZHloNK6D/6bI0irzwCIEuKqkAoAUdhgOqODRe5AnPSLMdaTJZXagr72jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbNmPLWq;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264FB606A689;
	Sat,  2 Jan 2027 10:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264FB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PbNmPLWq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798885392; x=1830421392;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=25AzmixwUf39Q+w+fxJcsqwIJfWsMFDvMRyCEoImIYs=;
  b=PbNmPLWq84YRkJXayPCwgG5pssbA6bB+LmnLfu89dCZTYBy+8NGazY7D
   0YMYiYeBsWngs6c5a2wV+FpzzziNL6idaEHYFPD/0kfMoF9zOj8C8Fh+F
   qtrQBsZBBGPXjcNhh8HAcNeCnwqDPLMldLggQal4McCDRQh+UmkLsgHLt
   1dGp/AHC0mn4SmUy5LfvucfiyfC3HMLmTXOxSmZX3hFljFJvaN9vWWZUX
   5tQ2kMq/EWR9X4Ggmrnv/e4g3c5E5c55Cz5mQKbiqlHZGu+1/RTyok6za
   zDRK5e2HmXeS64LBd685SuovZHi85TFyGGRt5jHjaRmnu2AwfksbmdZgP
   w==;
X-CSE-ConnectionGUID: lHGiLIGoQcqIflHxYIfjig==
X-CSE-MsgGUID: rAIKfU9TQUuY5bT+5F/CwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7641371"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7641371"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 02:23:10 -0800
X-CSE-ConnectionGUID: vWqBf/AQRsSxE0p4tzYNPw==
X-CSE-MsgGUID: P7PjwRfaSwuQeEiCZ+Y3tA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21891168"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 02 Jan 2027 02:23:09 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjwGQ-000000001EN-05lo;
	Sat, 02 Jan 2027 10:23:06 +0000
Date: Sat, 2 Jan 2027 11:22:47 +0100
From: kernel test robot <lkp@intel.com>
To: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>,
	jack@suse.cz, amir73il@gmail.com
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fanotify: replace access_waitq with
 wait_var_event_state and hash access_list
Message-ID: <20270102111515.BJIHTHa5-lkp@intel.com>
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
config: hexagon-defconfig (https://download.01.org/0day-ci/archive/20270102/20270102111515.BJIHTHa5-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102111515.BJIHTHa5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102111515.BJIHTHa5-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from fs/notify/fdinfo.c:17:
>> fs/notify/fanotify/fanotify.h:529:17: error: no member named 'fanotify_data' in 'struct fsnotify_group'
     529 |         return &group->fanotify_data.access_hash[fd &
         |                 ~~~~~  ^
   1 error generated.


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
