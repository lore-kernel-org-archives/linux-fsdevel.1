Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377529;
	b=CzSyE4ys775K/EkO+HTssHGrkLEkNdZEP2ADWOxk58LYfuf6xGrfMcGbdZXI8IB6c9HU
	 4Je3tQ8ToVkWutammiFFPAgSzvoyckQkPE7JDZIMtutMBrr713ffSBeAxCrmdCSOR53an
	 ZwPmQDSxET9TGHcn4wqmoCvLT0SDNu98i4MBADnUVS2jvoORfWtx3Zy1//1txTHf5Roup
	 JlVVN1JK5+ukVn1yfUYBcqimXGbNoHjSiY23QZ0el0x9CxTcPYALnmSjU07vVwK1JkpT6
	 jh2vP4/L2T9vhPTs25q0PWkwE+Ffr0uUOQE+r2WwxWNzpVnxjLzpIl7ziEQqV01dfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uidmqZJvZVxLtWKEHgthlGb9iukzIHsX9V7qu4BVaB8=;
	b=oJnOD67IA1LC3OtezNweYW8QtrC82cI5uuCCpb7XGVSRuv03PBzN7rtbavjPLeMjDRrY
	 MAKvl1QUgvHcwIOIUSMZHMb5GldKJhXTRkU14ojnty95m9qBe9Mqlq77zyGMiss8swiBC
	 Fd5zhIadDgL8oI5FxzssE0IKlwriYRPJPxXJ/XTO7U6iLeyGyW89WssOk+rpL53Z2xK00
	 AOdaQechZHAO+ATLku1EW0kDhSell9Z3WJ/dVbPivjyuecg54nM5pZCCsN2ca4lFJWojf
	 kC89yNgx5tZJxb6cDMRWscY2TnVCjnCjZMlYCt5ZKY+xZxkFdmVzswHN+qGxdpt9d+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Kn++bKKu;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6509A606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 23:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6509A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Kn++bKKu
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso2069758eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 15:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797377528; x=1797982328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uidmqZJvZVxLtWKEHgthlGb9iukzIHsX9V7qu4BVaB8=;
        b=Kn++bKKujRm1C5caVKddANnAZ/KoEFrp/0P19BDLNyMUEbq/jk8zVX/z/FnKjoYuC3
         9IaT4Q6D1hnhrqPxfg0QiZeaw2ikKKz1Xvek1m9JOVr7tAautgdw1T+fxeg33Vc64JM3
         LU8ecCZmFDFCBQw21PYHtdQ3f/tj+0YRUjaHpSU0xLWJ6YyGg3IYWz2mpGKzyJtCaeEt
         Su+3ceKLoR9PmnnUjr7F5h8fWpnc50BqcOK+nJvD1OjV5q35cJgmlL0rjnMX7mI4VPSl
         UFhTHL+ERTjASiKfwVSi00V1ygwd/YFtEHpbV3KoFdjCZ11mvbR4kp3FtGqRKu1wmHuY
         SMIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377528; x=1797982328;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uidmqZJvZVxLtWKEHgthlGb9iukzIHsX9V7qu4BVaB8=;
        b=HXwr5ultH8+yyCwF0lO/DA5tf0xRZbabOXIQ2NSyFxPBlh5ftZXm3NWUAY2NvWVK3q
         WWVtNBRvz6zQv/oVlJjHuxbySaiRpwzDtK7rlqHhtifXUhP7b7L7tu4gEpT8o3DB73m4
         UewmVHS3bMW7lYHhIRMUJISYm0KekpdUY9S4C7Uvl6JsTWzga8gWujLr5ZMNM+WZIW5R
         22mJAcS/kO14FgzTkwnj5AtYBR4dAh4+vccZszltHmW4nm2Y9rpWWRSuG5cQm9FIVUtR
         jnUFV5VqYlKARP+kvMV2SyEG+p0PWkZfISXQ8PEBVgxqUJZw12VqV1y1/3PvDMC9I3fp
         amFQ==
X-Forwarded-Encrypted: i=1; AL+hErGyiSXXq56kT1nI/z+gPQYJbq2i13m62Kz8D/WdyLJq2EbgpGGALTwjgJ07lYghdEqSBSPd2JlIbieD0uoP@vger.kernel.org
X-Gm-Message-State: AB4q+uEuV539CrHuBV0k/fhQ+mnuzriBVwxi4hj+bMa80BpmuxgaAV22
	0hX0lLU4USxzhOICI4ZQwvuMiv//XQ9Z2iBwJ/y5xnfkPL6WmJgtLbA3ztGrc64jlCZw6FybeP4
	QA8UjC8I=
X-Gm-Gg: AZFdTZf4c8CDw79n2as1t9944A0zxz6KKqdDgS/e0kp9ow0aGq11KEvOCo1bgBIFJRl
	AOUoDZBCShpVQr5Q56p3RlwFhS3EVmg4aJB7fomoeFC5ljD4Tq5wuQ5VVLm10XvrE63WdgUk0bF
	HccHZXzIltYfJr1xXCJJr+ltTkwEYMJyWWFWJ4SMv855ymhR8wigP6J4poywzuJ4t+IFbuwoiOB
	oiBJasppraiRfEc1uFYBJV70rpR/E79NEN69dRz29J/sB/FUqdZ1eBwPjnljYAtt50cxmXUisIi
	8X7GPare5Q/V7ozlBEEEIPJvoRGbbBRFzOTIohpMb3B7JtHlLfZCZ1YaPC0hdpJKhQYiGn6FZ2A
	NIRaC0zf3rwztYO5DaHWqQa9eXCLlgR+nJVFlUVSASzqtIEVy7iC8xhAGyyJEUf6AoGHk4wgJy6
	+AhiZ+8XOLZ5ilynYT3uVc6n7FNpYewQ9t4SNVJ2pPxqK6jBCSzUfrfcCgHRTUkaBS/TErwPbG3
	VfBMaOf2Yi3+1xYZKR5Wq0TsCg1JXt/bAEUt8NGIDuEjvWV0gUTD6hZNB8QKz83uSRdyt20kIie
	O+ywhadmo2Aj1JhNxPTAH5S/DXJFawxC9yUNoCSwqClV4/RT/iB76X3NBhaKkKL/1i9Ovrl1kjJ
	khFmlZilggvHoRt9f3qk3bLk+Bc6N7pCDNbeIQTuQV/0LfERD
X-Received: by 2002:a05:7300:478f:b0:386:bc40:1508 with SMTP id 5a478bee46e88-38a57668e92mr321126eec.14.1797377528352;
        Tue, 15 Dec 2026 15:32:08 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a64d9dsm7684889eec.23.2026.12.15.15.32.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 15:32:07 -0800 (PST)
Message-ID: <be04a081-d2ef-41f3-add1-0ac63097f20b@kernel.dk>
Date: Tue, 15 Dec 2026 16:32:06 -0700
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: dahankzter@gmail.com
Cc: io-uring@vger.kernel.org, brauner@kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209-cfr-rfc-v3-1-5384314fa09b@gmail.com>
Subject: Re: [PATCH v3] io_uring: add support for copy_file_range
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261209-cfr-rfc-v3-1-5384314fa09b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied to axboe/for-next (f99d7b73ddac). io_uring/ builds clean with
W=1, checkpatch --strict is clean. Verdict: has issues - the one point
from my v2 review is unchanged (length clamp vs links), the rest of v3
looks correct.

v3 does what you asked for on the list: f_pos is not read or written
any more, and negative offsets (including -1) get -EINVAL in prep. The
two questions you answered (short copy breaks a link, audit_skip) are
as you answered them. The clamp point below only went to you in the v2
review, it was not raised on the list, so the author has not seen it.

[PATCH v3] io_uring: add support for copy_file_range

> +	sp->len = min_t(u32, READ_ONCE(sqe->len), MAX_RW_COUNT);
[ ... ]
> +	ret = vfs_copy_file_range(in, sp->off_in, out, sp->off_out, sp->len, 0);
[ ... ]
> +done:
> +	if (ret != sp->len)
> +		req_set_fail(req);

Should the comparison be against the length userspace passed, rather
than the clamped one? As it stands a request for more than
MAX_RW_COUNT that copies MAX_RW_COUNT bytes is not marked failed, and
an IOSQE_IO_LINK chain carries on after a copy that was short of
sqe->len. That is the case you described on the list as "links need
to rely on full completion to not break the chain".

Confirmed by test, same result as on v2: 3G source, sqe->len =
0xfffff000, the CQE is 0x7ffff000 and the linked nop completes with 0
instead of -ECANCELED ("3G sparse" line of each section in
cfr-test.log). Read/write and splice compare against the unclamped
length. The commit message says "(clamped)", so it is deliberate, but
it becomes ABI once merged. Keeping sqe->len in sp->len and clamping
only the argument would make it behave like the others:

	ret = vfs_copy_file_range(in, sp->off_in, out, sp->off_out,
				  min_t(u64, sp->len, MAX_RW_COUNT), 0);

Not blocking:

> The length is clamped to MAX_RW_COUNT, as the CQE result is 32 bits and
> ->copy_file_range() and ->remap_file_range() may otherwise return more
> than INT_MAX.

Only ->copy_file_range() can. vfs_copy_file_range() already clamps
len to MAX_RW_COUNT when the output file has no ->copy_file_range(),
which is the only case where ->remap_file_range() is called. The
clamp in the patch is still needed for the ->copy_file_range() case.

There is still no liburing test or man page posted for the new
opcode; the notes say they follow once this lands.

What I checked and found fine:

- Offsets: sqe->off and sqe->splice_off_in are rejected if negative
  before anything is set up, so nothing needs undoing. -1 is not a
  "use f_pos" value any more, which differs from splice with the same
  SQE layout; the commit message says so.
- Unused SQE fields: addr3, __pad2[0] and buf_index are rejected in
  prep, ioprio by io_init_req() as the opdef doesn't set .ioprio.
- Fixed input file: the rsrc node is taken under the submit lock and
  dropped via io_splice_cleanup(), as for splice/tee.
- Restart codes don't reach userspace: io_issue_sqe() fixes up
  cqe.res via io_req_fail_on_error() for IOU_COMPLETE.
- Efficiency: nothing on the submit or completion fast path changes,
  struct io_splice and the opdef structs don't grow. Always io-wq, as
  you noted on the list.
- The two commits the changelog cites (33e97a6c6080, 1e035297ffda)
  exist and say what it claims. Sign-off has a real name.

Runtime: KASAN + PROVE_LOCKING kernel in vng, tmpfs, XFS (reflink) and
btrfs. cfr-test.c is the v2 test adapted to v3: each case goes through
the syscall and through the new opcode on fresh files, with normal and
with fixed files. Results match the syscall for all non-negative
offsets (short and zero copies at EOF, len 0, wrong open modes,
O_APPEND, huge offsets, cross-fs, pipes, same-file overlap,
RLIMIT_FSIZE, bad flags and fds); -1, -2 and LLONG_MIN offsets give
-EINVAL and a broken link; f_pos of both files is unchanged after
every ring op, also when it was non-zero beforehand. New in this run:
a 768M byte copy (unaligned, so no reflink) is stopped by
IORING_OP_ASYNC_CANCEL within 50ms and completes with a short positive
count, and a ring closed with such a copy in flight exits right away.
No splats in dmesg.

Attachments: cfr-test.c (the test, links against liburing),
cfr-test.log (its output from the guest).

-- 
Jens Axboe


