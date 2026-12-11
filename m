Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003543;
	b=h9Gj1VerLHT7VVpIHjfIrLrcUvIeqNNrniDo5dhOvr0a7rKoSpd/wK6P/EEZqmDuA1bY
	 GVTtKrsn6r9tnGH1uHLDxF3yOGNDaoxNz3v3qx3SpxpNozWM8U4L3QoGK0LbEYPr7mFGD
	 K2UCCILqoPdk6zDFQWVeDbwWT83vxG0cpwUR1tbPr3sYJ/AM0V7fM6WtNRnItD5KfS76C
	 lwX4gO+yCCmCnNxNMz5pH4F4iGIHG+wrLqQbAnmEu/GHQEHkcn2XQc9ki9i/ZTVE8dQvn
	 cbn/PvsUeuTl17IiJrvY+iKX8gPRWZSueYVG3cXGQo68cVkCoGLDWFPVKMaRCVIBMqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003543;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9YLJoRli6OQu3Cx0R8wtUasgMFLFMrZ2umWtj+3S5IY=;
	b=eU4bWTJTfU6vJFd8zEtMe2yOodXp+NvBJodUgFQcxbBChQI1mVVdsdKVGGPCmq6jY+O+
	 eZZaPI3tPeUv/BnTNmXuAoT6RCufg17xHyCuDOlvik3mHHRpNfue7qiRti0UOx3aj0pAm
	 Nw31YT7zpNr5liFLGtk6Wq7CZKT+88aYpe9Bzpi8I2FEMDDaV6O+19WBBgjd5Jy9tza0B
	 T8g41P/+pJLP2+1+yiUeF5xJxqke4SRkJ8QMGI1+ir08dLP0rpJuR2PBhhzj/uIB9UrNW
	 jZx2+qETM81XGHr36iMHL6D2DvvXo9FZXX39DBv1Cau4rOkCFf9WzPcEfuA9/PVi9/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=niWwvX7F;
	arc=none smtp.remote-ip=95.215.58.110
Received: from mta1.migadu.com (out-110.mta1.migadu.com [95.215.58.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3012606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 15:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3012606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=niWwvX7F
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VqIQECi8n+OPQLEzya6Bc4cYekBMwyce/DApS1v6GAU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797003539; v=1; x=1797608339;
 b=niWwvX7FK8J1QcN4lvLGf0+LtCXEaT4OhMTWe7Wb6YOY9ink7kIE6xwNSKdyuWMwbbx3pMCt
 Ro8v4z3tSbyOf4jhUmsHnFfI+mK92WV0QayAS/FGjuZOCaaXDURculKRN1gBW8sLEogXPC+J6aJ
 In3dvMYLXKz9IQdjAxtGH69o=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 63ff928314f81979;
	Fri, 11 Dec 2026 15:38:59 +0000
X-Mizu-Trace-ID: 63ff928314f81979
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 07:38:54 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] kernfs: fix a race on the count of mmapped files
Message-ID: <axwY-Ho8-YK1RqED@linux.dev>
References: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>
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
In-Reply-To: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>

On Thu, Dec 10, 2026 at 09:23:13PM -0800, Andrew Morton wrote:
> kernfs can leave a file mapped after the file has been removed.  A
> process which has mmapped a sysfs binary attribute keeps access to the
> memory behind it after the driver has removed the attribute, where it
> should get SIGBUS.  The same race can also fire the WARN_ON_ONCE() at
> the end of kernfs_drain_open_files().
> 
> It is unlikely to be hit: two processes have to mmap or close the same
> file at the same moment, and the window is a few instructions wide.  I
> know of no report from the field.  KCSAN reports the race.  With a delay
> added in the window, the mapping stayed readable after removal in 20
> attempts out of 20, and the other ordering fired the WARN_ON_ONCE().
> With this patch the same tests get SIGBUS and no warning.
> 
> The cause: kernfs_open_node->nr_mmapped counts the mmapped open files of
> a node, and kernfs_should_drain_open_files() uses it to decide whether a
> node which is being removed has anything to unmap.  kernfs_fop_mmap()
> increments it holding only that file's of->mutex, while close and drain
> decrement it under the hashed open file mutex.  These are plain
> increments and decrements under different locks, so an update can be
> lost.  A lost increment leaves the count at zero with a file still
> mapped, and removal skips the unmap.  A lost decrement leaves it above
> zero forever, and the drain finds nothing to do and warns.
> 
> Make the count atomic.  Taking the open file mutex in kernfs_fop_mmap()
> would also do, but that nests it inside of->mutex and mmap_lock, which
> nothing does today.
> 
> Fixes: bdb2fd7fc56e ("kernfs: Skip kernfs_drain_open_files() more aggressively")Cc: Christian Brauner <brauner@kernel.org>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Tejun Heo <tj@kernel.org>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
