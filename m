Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641193;
	b=l10+TOwvngJfgl15H4HM5sFUCUFVl43BWqa9McNahlbOq4jqyo+soKKss2jOugZCJMum
	 YQzbaBbHHHhKLear+MHG1tbKbcaGEZFt3g5fv2H73bqy638udX9Xvcc0KAuADuMmLVuFK
	 xx9Q7jFOngj0+m/Z0+7ALvs+lKdO5FF6TemteJpGmQvHyDEgrviagL6QrlQUpEZdZ47aF
	 utlr9Xr6829WPiUQ8+o5lU5mM8d9scm9dcmwHdslx6wfft3xZ5ZKAWs7NWQTqU60jzwm4
	 2p0qNqxvc8POC78rnzCUxA1bRX2obaYFC9/r0r0wQBV0b/xdwwP5SXMyg8Z1dw0L8dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641193;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=2G+FUmae82ojS46duYWNegSXFPzN7AKKb1ttsKu7TLo=;
	b=cS6xFjFgnzqkErr+kL27thqIfhOzH6zW9Kg4RNouWV/egvjJZgQqrJJ+LBE/XXxx9hIO
	 dPSDUlfODR1Eo1EAFyc3cnSBnJF+I4reB8m96WLFPK2OmHE90cTckrpMM5ThCTYmXJdkX
	 HuF7pvnmFsjYdqsCI7kbiLOlhsDrxD6TZ4vvDbwdxiNDsMioXnrqRcZ8frtobpqpLnJuO
	 0q2wl24Me5teoHoKJT+eQhG9fF7n24PxMWMU+2esC8wkBmn9mVtzzWpZWGaE+dAnJr0HU
	 JYgeSpJ3LR1kikTv8ZD9xLxlrtHynONFMoD5XMA/pm51t667kcncN/aaao3EetQlK8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qILv6epU;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A99F606A683
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 14:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A99F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qILv6epU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798641193; x=1830177193;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2G+FUmae82ojS46duYWNegSXFPzN7AKKb1ttsKu7TLo=;
  b=qILv6epU6zKM/qCV+wKgFZnqNbtZ8zxFn8VyrZYEiII5ld6HT7lEI+Nr
   nZCVgILyZyeKubU+la1jbukmgzxvcCbqPAXpeKnOGN09ewDGQHUAB2lvM
   aNXgdOWvZ1LKJw40oeyMAZHJJbyuIGMH8WiEJQgHdU+XZvI1rh54yRBk1
   g2arC96B2uR4vVxp/VgwJW11s+KRegrpvKvZtkzQuZnLFhnBJfYgR040e
   iiIwDjdDy45ko9WB7YVkt6eIYcmbw1iYB6ZVfQxeLe/gjjAeB06+WzPCp
   UAWgmcKR47u6j2H1fRML5dVWGWYu1nsVSwZDxIMSh3ZOCAQTmoaHzxudw
   A==;
X-CSE-ConnectionGUID: ssD5R49mRWib6Y1PT4jl+w==
X-CSE-MsgGUID: u/sbg7K1SnOYuGNL3PT/nA==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38458056"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 14:33:12 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:6290]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.5.24:2525] with esmtp (Farcaster)
 id d239711f-0b0b-4f26-a5be-50645ce0968c; Wed, 30 Dec 2026 14:33:12 +0000 (UTC)
X-Farcaster-Flow-ID: d239711f-0b0b-4f26-a5be-50645ce0968c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 14:33:12 +0000
Received: from 7cf34ddbb23f.amazon.com (10.1.213.26) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 14:33:10 +0000
From: Daniel Rubinstein <drrubins@amazon.com>
To: Bernd Schubert <bernd@bsbernd.com>, Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-fsdevel@vger.kernel.org>, Jimmy Zuber
	<jamz@amazon.com>, Joanne Koong <joannelkoong@gmail.com>
Subject: Re: [RFC PATCH] fuse: take i_rwsem in buffered reads to exclude truncate
Date: Wed, 30 Dec 2026 09:33:01 -0500
Message-ID: <20261230143301.57482-1-drrubins@amazon.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <65af647a-3689-4d60-aedf-775b1e96e699@bsbernd.com>
References: <65af647a-3689-4d60-aedf-775b1e96e699@bsbernd.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Thanks for the review and the pointers on description style.

On 12/25/26, Bernd Schubert wrote:
> It could actually retry the read once for FUSE_I_SIZE_UNSTABLE or
> read end > i_size?

I tried that and still got zeroes, because the retry can run before
the truncating thread handles the FUSE_SETATTR reply and sets i_size.

> Feeding the problem to AI, it suggested a truncate semaphore
> in struct fuse_inode, with some deadlock handling needed.
> [...]
> What do you think?

I think the truncate semaphore approach works best. It fixes the race
without making reads wait for writes or fsync, so concurrent reads
and writes on the same file don't become slower.

> I think where the patch could introduce a perf regressions is
> O_SYNC/O_DSYNC, and reads in parallel to writes.

Yes, the original approach had this problem. In my tests with the
truncate semaphore approach, reads running alongside writes,
including O_SYNC and O_DSYNC writes, were about as fast as without
the patch.

> /* A read racing with open(, O_TRUNC) could return zeroes past EOF */

That's clearer, v2 uses it.

Daniel
