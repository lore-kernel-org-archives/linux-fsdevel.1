Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053154;
	b=J2zXk315aPU5C2+S6biHENthVFICbDe8Zqrt9BhjTWYRwoK1mxcfwXLjh27SS93cj30c
	 DXcrOfSjWOsLxO/USRjDb5hCc8wkbHDEI7pckHBH/JG9oXFH0cV7LpSTWqMY4DEsO+zuG
	 qCV90pmOYH8BlfN+TBqU5pjMLXP5CjK9+GUD5G3/eoi7025KaCS+O83sCm/7PxazwD561
	 BQmyxKyH0FQOqLn41xGN4Ssq/YCOtN1kgb/rlrn74O0XcGVZ7hQ1DfEJHh3qvSZRBInX3
	 wsmlF+Erdwp+o0foa1/LmlbzODFvGyDqoQ3VanfzNuVRgwZ1j2ZxOZiTaTmOoslLMsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rlznxt968jARr9e63S4TZmDLjn3YhY/FOmizXI96CLI=;
	b=yoa6wDCmo5/bez8Bg41Pfj9hhClvdg7HdW3PNyKIjCg8QdfbDkunGUYdjr7F2cymSz9I
	 pp3L8q+HxY+0U71AyQbkYGbOHAO+W1XcoD2inLiLuxPnAZBTk3UZEpJb0bvMQY+xLfzl0
	 rVmD26UIOEMYLlXrfRW3WiTHKw+9GkSvSZLIAA/uaxABHQYxc7qLd27VS9s/900T9P8J8
	 tixlD+RCz+3hX33c8xlGk19baJS35F4wOMEtQx8mz+xXaUIbMAiufK9FpJka+TOovu3i9
	 vrI6N7o4lV9GcpKaD7H0MXRHwbDC1FKbfciO2TtdprByD10HXZVKb2XVJsOtft0CRqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmiOkEHc;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82E8606A325
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 05:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82E8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmiOkEHc
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dfe501002eso987354b3a.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 21:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053153; x=1797657953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rlznxt968jARr9e63S4TZmDLjn3YhY/FOmizXI96CLI=;
        b=DmiOkEHcKUhP4Wb/0bGbwpRSSMM99M12dNdE4Hp9yXDny3eGSYOlQ5zxr8ahhE+eXO
         jyuI1LJ+JQe4yz5PK/32Ea6KbXrMe/Hqae33Bx6AarlBIOen+NvgQyF1rrjIko1Ga0hf
         yK7nsoEV2tSr5ssM688J9PMl18I9sbRonfVljTtovSKLNwSB6zQ578FVE6TnsPU95IaY
         T8A4Oj9TxXr9vUQ80SGnKLmoAVJ9RmFgyOOeCMv2m+8DBMA9YQuPUSW0+5r9bwExfxYq
         QcQUOB+8apgWOaiK53qQUo5H4+FUdfUux9IJGzFeXfob7n+60WSDP1ulHtWTasLqdEuH
         adNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053153; x=1797657953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rlznxt968jARr9e63S4TZmDLjn3YhY/FOmizXI96CLI=;
        b=1++36RGhiTFOOSWKqjlelerZlJgzWM3wjnjbpw1TpmjR3iALpghOe2OiB6npAj/tDi
         x5yMWtojX1A0Msw3SH9YcDGAV5cCLsHITP73qBSy5++201dRnrFIKGn1DRp/MSvjYAk3
         Uh0HKCFmafAflvJVtMs3fBvW2eClOP4UCP48DRRn2lDn2L/dsSQN/M9ASBUmtAXS7zgs
         7Pi5lqDWyQ+pX2A8idbg8X9UNgxMbSDkQYmH6d3TgbK2gY5s4z6nZ10SRGxFwJzRJWGS
         /1LecDJNEFahMxzul9ZJOGs0JFap7O7318f4lrFBYQHkwpvnWsOFA0FhnOb1MN8mDTSR
         i9Mg==
X-Forwarded-Encrypted: i=1; AL+hErGbpDqq8xVJI3vx2oVO4FkLVn2vXyDYvzMsrVdTp1ZhArMPe8iEDr+nlX4gD0iKtdOcXf0rvECQPULanHTR@vger.kernel.org
X-Gm-Message-State: AB4q+uFcK6OByzy9erzg4XPO+rCMpnB+fN6SIVrLuj1DYXutQyyGvfwA
	I7ZTDUolFlbtpLy5wm1JwweXvlEImnbH/1i7rYCaz20cCjXDelhB7uwh
X-Gm-Gg: AZFdTZc6pUPa7ifx2qdIapEmnb7s6HBOcHo7aIVDOVCAVYj6lTu6Lt9rgtSgJj527TP
	/iO2BIJhK568+uxM7InY+v5smSdwV44+yMx+FuS9nx+pWYtVbGqyoB17xQjEKNpyAjvxzgcTh1Y
	7z5L/lOFxR31i5lCECNmiyXZKymUdmJ4OEJXE2yUTNqFFcIkvZlKnU/pz11iUZj6oGD7k6Krnk+
	sb3ExnoR6FzSN4xCOQoZNYuDdIGWUS2mKwbdXEcwgI5LYbt89D8B8n4pAdJWHbtkN395mSEzXrb
	zJ755usHTMRiLrEOFKhcZcmGUiqB/h/rYzLSe4ro0KQVU65D/PlND6Tle37wZWrhryhYqpU4/Rd
	jdRiCRFds8m21MhY+sXMOo9drb8E/ahZ3GW/dLKzwFLYCFaRQrxxo16+FNh6kavFv3GiiqgVPVp
	Nx089QViWLb9OBqPpzOs9P1X/fbO121LyjyyRZNwpoU1oSMMy81qNB/mNw7JHLiu1dO6LCyhDt6
	/dCc/7aVxDIiQImYeUqBabjPGNAb5/2OnGEi7vgUAItZ1Xqy6EaXJFLzqqURSg/gawhfhVJQOJ1
	4FcuBx9HwTjoeh0ZTR6kf1gHfgTRm3Qd9gM1YEax1e3ZId1EH3DYCEwrK7Xo9iWjDXPigrNkxOK
	CzyaypA==
X-Received: by 2002:a17:90b:4d05:b0:3b8:adae:c2f7 with SMTP id 98e67ed59e1d1-3b8e06beb79mr684020a91.50.1797053153108;
        Fri, 11 Dec 2026 21:25:53 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.243])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e96a9dc638sm632057b3a.26.2026.12.11.21.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:25:52 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Josef Bacik <josef@bacik.io>
Cc: Carlos Maiolino <cem@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Dave Chinner <dgc@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Amir Goldstein <amir73il@gmail.com>,
	Daejun Park <daejun7.park@samsung.com>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED
Date: Sat, 12 Dec 2026 14:25:45 +0900
Message-ID: <20261212052545.6-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
References: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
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

On Fri, Dec 11, 2026 at 11:19:50AM -0500, Josef Bacik wrote:
> I raced readahead with hole punch for 2000 rounds, and none of them left
> stale data behind.  If I take the invalidate_lock out of readahead as well,
> almost all of them do.  There are no new failures in the auto group of
> fstests.  Patch 1 is only compile tested.

Thanks for fixing this. I tested both patches on for-next ab1a77ab136c
in QEMU/KVM guests: an nfsd server on XFS and a Linux NFSv4.2 block
layout client, sharing an NVMe/TCP namespace from a third guest.

Patch 1: the client writes and fsyncs 300 preallocated 1 MiB files
while threads on the server keep reading them. Files with stale zeroes
in the server's page cache afterwards:

                        mmap    POSIX_FADV_WILLNEED
  for-next              300     0
  patch 1               0       0
  patches 1 and 2       0       0
  patch 2 only          300     300

Zeroes reaching the disk also happens. With a 300 ms delay added before
the conversion, a 512-byte write on the server to a stale block zeroed
the rest of the client's data in that block. With patch 1 the data is
intact.

Patch 2: 40 POSIX_FADV_WILLNEED calls on a file that another thread
keeps overwriting with 512 MiB buffered writes waited 1.9 to 2.2
seconds in total, and about 0.1 ms with the patches, on a kernel
without debug options. 2000 rounds of hole punch against readahead left
no stale data. Without the invalidate_lock in readahead all 2000 did.

The other tests also ran with KASAN and lockdep enabled, and they
reported nothing.

Tested-by: Daejun Park <daejun7.park@samsung.com>

Best regards,
Daejun
