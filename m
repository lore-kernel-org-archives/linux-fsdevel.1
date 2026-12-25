Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231330;
	b=DiM66IuUGL8tyU03riTU93egJjOQm0PCGG+6y+bLVSov+IfT7wm5sOdlD9LNEpk7u8Ir
	 ZMAnpXp5QMISeFHcwKC43llCiTgnNxpDinabnLxSynG/2RFCkSaNXpTX3TnYUaf5Wff19
	 2E7W1MhKVOPZhA2kzQd6SCWBzh6xmXihcnq1b0dsaUB6sVtagFWnzCaxCe1NYC/+XBQ1m
	 mQdRS3zQkMTdZwdvwkuThafDpy/I4GmOcnqrFbgqyAaKJBMatAjoUif+Rcs2tZF5YdmCd
	 9xB/yM2/DBdMi1OhQHVFzbLLb90+S8KPDazO8RZQZPfzwUs6VzDxU5/5Jv30pw1chgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231330;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=8jw1OEVB7ZgMkB4z1hmsn//QrZkpxaOMWowTQ6Pyt/s=;
	b=A6tUrzoFNmBVM5Z90et0o5/upUGAiS1P3rQnyiJjpEFCDtAuVqWakNgxccCuo5XgeaBl
	 wdfAdrQ9MB1NAN5lTJDbZ23rB4bcDfqtr9RK3vK5DsLaYrrLR/0U77I8ictgyqk96VSOE
	 SpbGG65mlbO5Ygt4xzAmhLW3nuhWiLtHOp/f+oq6GLbuyqkMgFuM2vALM5HGmlv9TjkVq
	 Ql9ipJsLV3OUSwhptCEnwctOgzcoYTrqCgLbhIFqhf7hOTohwRZ5Z7J9vIXCmX8zmKFxH
	 v4ce19jDmzVPe5fLtV7M0aWXBZJJNUnB0hy6v89DeY4lIYS/1OuKtyDoB9QOrwSeUdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xs4all.nl;
	spf=pass smtp.mailfrom=xs4all.nl;
	dkim=pass header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b="l9/dZqkM";
	arc=none smtp.remote-ip=195.121.94.186
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.186])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F6F606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 20:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F6F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xs4all.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=xs4all.nl header.i=@xs4all.nl header.a=rsa-sha256 header.s=xs4all01 header.b=l9/dZqkM
X-KPN-MessageId: a28242e2-00a3-11f2-b88d-00505699b430
Received: from smtp.kpnmail.nl (unknown [10.31.155.7])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id a28242e2-00a3-11f2-b88d-00505699b430;
	Fri, 25 Dec 2026 21:42:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xs4all.nl; s=xs4all01;
	h=message-id:date:to:from:subject:content-type:mime-version;
	bh=8jw1OEVB7ZgMkB4z1hmsn//QrZkpxaOMWowTQ6Pyt/s=;
	b=l9/dZqkMRIwULNnALLLRNVCsGR2TptJ/K4Cen2Qbsc9HtN+D8oSOk3Qq06HeUVbqJOKcOh/sqtQhn
	 twAD6jW4R/vagD9RdMpi0D13dZIBPJRA4na2Z8MvYWAZxOV45XAa5N9CbW7xk+gDhVsLmQ6BE/b1j1
	 ImLB5HLO54KTcLGoZ39M1TzCo5svhy/L46Ai8qLymtTnxycn8haXVTkmqYkl0pcqt9rjhS7WWCsC82
	 Uh3YGMZmf1ZWC2EzWM3WTL4KZHxC9lLLaxbSk85B9083lWjJ2Q2sH4f4NfWx4XsF8kxm57PIAQOvIW
	 U9Twip3oZZBqQvDIFZ6ELWXmRh0tesw==
X-KPN-MID: 33|In75qgsWeSeql4gKPx+DoaKCGvuvfNPiPtWr2crkeyEgBec1+6+FdoQjqCxULIk
 G7AOK/++2Oixlk+tsqQIuOLzc+Wii82OwnzLUFLgnJeg=
X-KPN-VerifiedSender: Yes
X-CMASSUN: 33|ToL1EPJqKo9eFNm/vx8HvRHLXF5l+BuHVCaA88bqMOnpAWdClxTG4wsrKd4W+uT
 JKpIq2KPLTDDwHvhJKODkmg==
Received: from [192.168.122.1] (unknown [178.226.154.85])
	by smtp.xs4all.nl (Halon) with ESMTPSA
	id a01fc02e-00a3-11f2-92e1-005056998788;
	Fri, 25 Dec 2026 21:42:00 +0100 (CET)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] fs: only set MAY_APPEND for writable opens
From: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
To: Forest Huang <foresthhys@163.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org, 
 "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
In-Reply-To: <20261225025644.1429379-1-foresthhys@163.com>
References: <20261225025644.1429379-1-foresthhys@163.com>
Date: Fri, 25 Dec 2026 21:41:54 +0100
Message-Id: <179823131445.17952.11775095514365435534.b4-review@b4>
X-Mailer: b4 0.17-dev

@Christian, that contract line in inode_permission() ("When checking for
MAY_APPEND, MAY_WRITE must also be set in @mask.") Shall we just remove
that line?

> build_open_flags() adds MAY_APPEND whenever O_APPEND is specified,
> even when the requested access mode does not include MAY_WRITE.  This
> allows an O_RDONLY | O_APPEND open to reach inode_permission() without
> a write permission check, but passes MAY_READ | MAY_APPEND to later
> LSM hooks.  In particular, IMA rules matching the exact MAY_READ mask
> no longer match, so measurement or appraisal can be skipped.  It also
> violates the inode_permission() contract that MAY_APPEND must be
> accompanied by MAY_WRITE.

Is this a real problem you encountered or did you just let an LLM loose
to find hypothetical issues?

I guess the semantics are that if you do O_APPEND you are indicating
that whatever you write, you will append. Then if you don't write
anything, that's fine. What there is in the man page:

  The file is opened in append mode. Before each write(2), the file offset
  is positioned at the end of the file, as if with lseek(2). 

does not contradict this view either. Note that there's no real bug
here, the acl_permission_check() does not care about MAY_APPEND. What
you describe sounds more like an LSM bug to me.

> 
> For O_TRUNC | O_APPEND, treating the access as append is also
> incorrect: truncation requires general write access, and LSMs can
> consequently check only append permission before the later truncate
> operation fails.
> 
> Set MAY_APPEND only for write-capable opens that do not truncate.
> This keeps append-only LSM checks for the operations that actually
> append, while read-only opens retain their original access mask and
> truncating opens are checked as writes.
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Forest Huang <foresthhys@163.com>
> ---
> Environment:
> - Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
> - Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
> - Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.
> 
> Testing:
> - The verifier uses two distinct files so IMA's inode measurement cache
>   cannot suppress the second observation.  A child process drops to
>   uid/gid 65534 before reading either file.
> - Unmodified kernel: With a MAY_READ IMA measurement rule, the ordinary
>   O_RDONLY open added a measurement (3->4), while the independent
>   O_RDONLY|O_APPEND file added none (4->4).
> - Patched kernel: Using the same configuration and initramfs, the
>   ordinary O_RDONLY open added a measurement (3->4), and the independent
>   O_RDONLY|O_APPEND file also added one (4->5).
> - Both KVM runs used the same verified configuration and frozen
>   initramfs, passed the IMA policy-interface preflight check, and
>   completed without a KASAN report or kernel BUG/oops.
> - git apply --check: PASS.
> - checkpatch --strict: no code-style or diff errors.  It only warns that
>   the stable@vger.kernel.org request suggests a Fixes: tag.  None is
>   added because the relevant permission logic predates the available
>   Git history.

Yeah, OK, definitely an LLM. We don't need this info, thanks.

-- 
Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
