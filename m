Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536210;
	b=EBzS6tHhUs/8j3ztyFk33s5MLxcZlwtd2WztBld6w0d885gnD7uOJgy6SmMSgTFlcfWU
	 wKG7ppKPTC4vLiN+RR8ouqCrTsgPav8rSXCyFQpBwc+f2P9dvrN82LKkkjCE6srVdC2Mw
	 Cqt/YcU2AX/htViRO1fm6uuh85GRElL6XpXsPy/pTf9xXFOQ5FjP39F5H3co13CALRvnr
	 mIqiPz3DRRi9GFka5MVsN3EhXB9nyqY98vgIhqb3SPqM3JTG1HnGOVHgsbyqQSf2Znn6c
	 goBdEttFCEddb7/ijd8h7nLEip3gp8oyj+q3XPuSZGXE9mB2X3bnqEBIJ1Mq3flaYPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536210;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=v7KUOPdWIyEx19YqTI9J+OOM3u/014CVUgT6cJxxxec=;
	b=GV/ZafvS8PzMZbfyv5W48aZzFQeGSs17dy/2bQwG16uAQL/GiMhwrRTG6QsXKDjmjx27
	 CGYr/jpxG4fz+udt+tWS44aJH6yJbaXK3kTmLu7Q6SX5efQACYemqtGI4d5Sw7uH9U1PX
	 /yCxoViRf4kPz53RpBEOX/a5FQMAf7l4dJggCRRSduyrSVhRaSh9ksLFZoLdMjoC5699h
	 xiQKYfkMcPNm/oI7C1k82xYOqM0EgZQZEftNmTVNa9o/SKFpIrJKVAFN79iZLA/GoZzu+
	 Ype9dsnrxx0/XI87JAdtsyE3ULD0+ffM1W+dFGfS+AFzUmnVjtF1PsTaUf0yaHyBgYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aHw8iOBF;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAC2606A31F;
	Tue, 29 Dec 2026 09:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aHw8iOBF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798536210; x=1830072210;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=v7KUOPdWIyEx19YqTI9J+OOM3u/014CVUgT6cJxxxec=;
  b=aHw8iOBFKUFDJQJxZSrzthcIgik5phszTqbnyaIMvVh9e+WBUWV32BBi
   T4QFI8uakjsqGTHXJdqc03ruO4YrkVLcqd3WXluaes9K1Ov16nhHuIpYY
   N0uSYNnMo9UzsshZzsTpNl+tACJMvNzVi4MTrtPJI+OoEkEoqJIo9UEtw
   4Za0jyy+2Ga4lPzaJOSW6ju+j0H8Y4omn5ghSaYD3sMv0BMWpM2ejzix0
   2Z12MIR6G4ewDsoFKnUYMVHg2cltgBcg3zon3RSmdBYDeffqZ6LMNKN8R
   wNjOvnMVz0t95TBjN1NZ/Me0LOifLpa+21cUXHQOF7tQ1VV8RER1v2HKD
   w==;
X-CSE-ConnectionGUID: rLCPh3ShSvS73+MItxANDQ==
X-CSE-MsgGUID: 1hDelzz4RUSGRpHcgcu42A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7487249"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7487249"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:23:30 -0800
X-CSE-ConnectionGUID: 4kmPT5ZLRmG19qC1paTkoQ==
X-CSE-MsgGUID: m1I4sjS+RIqSW2kyIwyUSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20418549"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:23:27 -0800
Date: Tue, 29 Dec 2026 11:23:25 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mohamed Lamine Karaoui <moharaka@gmail.com>
Cc: jack@suse.cz, brauner@kernel.org, W_Armin@gmx.de, HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] fs/nls: make the get_utf16() types mirror
 put_utf16()
Message-ID: <azN8DT3jKF-Dz5wa@ashevche-desk.local>
References: <20261224072435.2834522-1-moharaka@gmail.com>
 <20261224072435.2834522-4-moharaka@gmail.com>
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
In-Reply-To: <20261224072435.2834522-4-moharaka@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 24, 2026 at 08:24:35AM +0100, Mohamed Lamine Karaoui wrote:
> put_utf16() takes a CPU-endian unsigned value and stores the
> converted result through a wchar_t pointer. get_utf16() is its
> counterpart, but takes an unsigned value and returns unsigned long,
> although its input is always a wchar_t element and the result is a
> single UTF-16 code unit.
> 
> Make get_utf16() take a wchar_t. For now, keep the unsigned long to
> avoid being intrusive to the calling function, which uses an unsigned
> long. A proper fix would be to make the underlying function use a uint32_t.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


