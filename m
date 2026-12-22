Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952306;
	b=sSfgv8Lf+/m7o5r9ygZvWhZE6vldH5x+3h61PwQrLehpKNmxsLIbJ6Y+fft1pFKOrySD
	 tJ/9+1lwyGnmr0Z9SNCO86t3QHTLB/kfWSDvJ5u/l9g2ACfED1hPrKe1gNtHKv5Lcarzi
	 S1m6+/QTILd6oQE9Foaz9+P8gtejS4xeUZnLN/Ucm1fUuaOPK5pwk4lyb8mWcfH9Bl8hj
	 o/2LoE9BdmQbL4r+y35PX+oOcu99Ak17lVodheUwgrKkFw+xC7OIj60/eVL62KQCo47/I
	 eaBh14ZHtKcp/xYFgFHUiu6UojUiE/H1ho2GhZXBC/hXsU3K0Y+vDL2mNahPv++7nkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952306;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Ae9NdRwuqtBTK/8PZDs37wonDIEy3e+QGTeGV0jeNZI=;
	b=4mXmj0cjJC9pSR7dIzPaL9naJx7n2+9oTeTsR5giRhpJMAL1cmGAn63p17CUVfwN3mGb
	 qwIPY2trqMgq8COke+vkbVpmbJi8sVpDTvVDLJfDvPyCT9tZtUupcLdibnbqmFS+1UU30
	 QSVFbjIKTCij5vZmjOX7wTelcXtLSn2TLCJnfoBG9/lJ31YJt0VsJLS5LMcAZz+Wq64Xj
	 RKOV+BqqPbJEgli2uyQygjZtviEePlqcuaNLGGOIoreTi6cIT8DJ3eDLbA7jDiM66QzhB
	 pbSy40XgpwRPmtI10jW1PHqmRnq7T3wjOvIbcIQ3P98QgqGsfwhU9FeRs8sa0InSAvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="iMTa8/n4";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789E9606A31A;
	Tue, 22 Dec 2026 15:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 789E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iMTa8/n4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797952305; x=1829488305;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Ae9NdRwuqtBTK/8PZDs37wonDIEy3e+QGTeGV0jeNZI=;
  b=iMTa8/n4P9eVNvI4x2w/ay57BTFof61bjJufU0rHu9bILunXDkXzaKMH
   IGgSJfB3Uh7C/AgVsMfmy9XiFhtVdjS8uWFHQl44rIWG/mKlTUfRjB94A
   NPmDuK5MH8qj5mGPQTL7zlWPjdoVJGJtfCRF3ZCg2YpErKFQAKU3DtviN
   ipiWx8AWwa0xfqWsH/eD9aryi1woFSI1qc6bRoL9cLXpbJWArRBq5CUx6
   eDrtqaH+A8tVSurDrjHtDm6Mfs6SARNY7ISGl3EtLw1mfjVjT1m81LDRs
   SpUAB+iA3qPsMJ7nwYhAcwHCnXYQ/D5kLAP/Q8Ue/fq3YFnqIgUu3c/5b
   g==;
X-CSE-ConnectionGUID: 4LnkAgOCQZiAjObP2A1juw==
X-CSE-MsgGUID: zAqrYpQlTX6lEHMMXeD3Bw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6995782"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6995782"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:11:45 -0800
X-CSE-ConnectionGUID: VScS2bnfSVOa7q1vgpiQ2A==
X-CSE-MsgGUID: lFh1njLoT7iyX4xqcQxYBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19778185"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:11:43 -0800
Date: Tue, 22 Dec 2026 17:11:41 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mohamed Lamine Karaoui <moharaka@gmail.com>
Cc: jack@suse.cz, brauner@kernel.org, W_Armin@gmx.de,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/nls: annotate wchar_t stores in put_utf16()
Message-ID: <ayqTLX6ZwHcLCDZ8@ashevche-desk.local>
References: <20261222134959.2148853-1-moharaka@gmail.com>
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
In-Reply-To: <20261222134959.2148853-1-moharaka@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 02:49:59PM +0100, Mohamed Lamine Karaoui wrote:
> put_utf16() stores the result of __cpu_to_le16()/__cpu_to_be16()
> into a wchar_t, which is a plain integer type, so sparse reports:
> 
>   fs/nls/nls_base.c:127:20: warning: incorrect type in assignment (different base types)
>   fs/nls/nls_base.c:130:20: warning: incorrect type in assignment (different base types)
> 
> Add __force casts to document that the wire-endian value is
> intentionally stored in a wchar_t. No functional change.

...

>  	case UTF16_LITTLE_ENDIAN:
> -		*s = __cpu_to_le16(c);
> +		*s = (__force wchar_t)__cpu_to_le16(c);
>  		break;
>  	case UTF16_BIG_ENDIAN:
> -		*s = __cpu_to_be16(c);
> +		*s = (__force wchar_t)__cpu_to_be16(c);
>  		break;

Hmm... Why do we use __ versions of the byteorder macros?

(It's not directly related to your patch, but just an observation that might
 need some clarifications.)

Also with this, interestingly to have get_utf16() returning unsigned long
instead of wchar_t.

-- 
With Best Regards,
Andy Shevchenko


