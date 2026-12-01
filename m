Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157811;
	b=oHjzY7nqwQTSRVCUKcJlH3iNUBFyWff22wRfUT8QssGeXpcykK7M8Lv+i80fev2fWu4y
	 Z0barTgXAlOELePWzpU9Gwb6davf+4RfrabUqIQbK2O2rVtuOXnRIdtv57s2F+5OYyDrd
	 lcIEeeM5gH+ThbOax+J4Js9kkE7id9EF2W94IR+bIWa+sOyMexgjhKP9wh24H2eP9Ncta
	 8XxnhRq6JR7q88DJr5QY3/FpKtgHn3y78KPflTpMas6Xy2qYm/nejurHZPUeB/uf8/KUw
	 tTMyjW2xtanIH9lgZNsk8pV09kVD3fdaBqpdntyDwRn0z4foVs9uVMMEuJMTVszrQ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
	b=ppGazV2Q9+PDWgRZ1wkbMO0qsJQf1at9e2dO+MI7PJDAV+pGDHNXRFsoPvbq0XQq33zk
	 ua+PfTOtF9IXZSZflqlqdCTK8jChOwj/fNRRjoaN0W/LUeKjb0ukkxzRVnbp7kA9vhZDR
	 1c7gG8vtKgb9LdeRnqWJlNoKyLxJPhgNyWXV8dMzgwuPniqk+Ty00BThj2q543r2E7z6W
	 Smy1kjQ0FOX3V7BIgKr8UJyrCm37VyMyzWsq9gQlIAKHc7+dJCvPzjPl6UW1fzkxdO0Hw
	 GZhxL5rdOvi9Kgu5xh/Ale8VthCQsUwRxvLMWDMitzVOVa3r3uLkEHCzaZFyKjv7lsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LXOg/B8K";
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA6D606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 20:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXOg/B8K
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1814049e87.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 12:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157810; x=1796762610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
        b=LXOg/B8KmEnh9Yk3RsENDVrRSiNZ5vnALY259fefQq06XuWTkpsPcYazucWSg+7prp
         q7kJ4Mz7FIkyHiDfDuzMQ7zIb4oTYs6O7JO3PYlVe4mSTvHzjwkwtuZcJ5CrTfa/DxZr
         1hHBLfgMyvbxtczfuUukaYdxRL47+9jUpx4aunD2Cl8wv+Y0ypbmfB7qYIvCaTjbPOd5
         qSWFT9ECU3XGsHv9ErPACNVYTqXjX1fwsYTfsHhCappXcDrCLxQHsb7HsJZhlA2FK9Ly
         6sP5350TF0F6lw4hrzIkX7OFUonGsXyfFsCUKWW0PUb+38lI/a2sgujoARwPbS2Hok5u
         bZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157810; x=1796762610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
        b=qTuwLdIfWLi6huJoNK1/6lFthrUFaVv07Duq8T8jJyFvj+e2kctBzrznlnP7s9d2TN
         b+oOzTmCTi6W9MuWmnCFzSlc2G8WBrwKNao5Bqswltdp4tBed9otYRpn6c9Zq75MewdW
         wpvJgCESPXrmQQ+Ql1jxP85QPiUMN7n9+53acBErtjM7EqKkPJSj1fg6Lb1zUG5oW0z3
         gqYkR8grP2LlTg29hAQzSa4ollB0be/Td+HpltU2wLUY35Xox0L7rmJ5YneKYWs2mhCK
         BOh0ob1WK8xenTiT2zBV0T6D65IR1nkp4pNDRmA1hKexZ7JY1/su1ZtKTnYWd+eY8bvX
         vbIw==
X-Forwarded-Encrypted: i=1; AL+hErHERadtYIgWUMR/Dh3YYBQbpHxegMV3CY2sV4QQB5vMskkEc9l92aOWgj+2+KHwngB+UmbhQmtyAzR+Fj//@vger.kernel.org
X-Gm-Message-State: APuU4Z9+RyFBRfD/7xVWDaNBATdObZdof8pY3LXcSxhXWdPnOHXcLXX3
	UXj2BYaDEMAH1Rf0BA1LYPcbJfjb/+8UkZhPPZOjqfgeN2gkzn1adVjK
X-Gm-Gg: AZFdTZfZpBGrOFj8LjVWtTA37PhqiXNXLOQbUH97cmDMZ3God/A5SJyOWZ6G28nESIJ
	7JtSZFxjO12fbE3BZ/U/jati/64LhblEo3ob/PLh/rFetv0FTLWQm4xA9lBe8B7JPYU12bdMFRG
	qDJYwX1WnV0eLKMiwG0H2toEY+1G+ruICio1ZHUrrJVYxTIHmqUWwzIMgOwunuQ3+YnQHNmv3Yj
	tkcjHAeqNzuxbkOW1ysUEC/p6/hcmZ9p4kcRzJBMfVJdHfNhKycBGFxvMYngQyBP3C1pjqIVEpb
	mDa8gqdHA3buFmlsHE7F7Q4VgLSnzNW/4Ovyx9iagiV42qu983sdW474jXdNTYuInmv03PcC7dl
	ii/OlQfmkQffzpAQisyUfJE7msCrMvfIPWzRFjIUQ5naX6nxKabtVziuLiFbnPXbrVa1QF3o9a5
	8Uj6DZnZz/bD8ChTakYnWcA8x8txVwYQmVEJxh0W8+0MYGjHrbGR4MjfhsFIpe4cuHyysCL9/8V
	xF2VlH2S/0anYHAfLw0JKdkTLenz5vau0WdYN7uftb3O0IEHyAk4Gg7urd/2Wcgq6kv/PfhutDz
	qc0gnvd5JF8qI1XDEgp0MU4a2oZSb86oMTrklYxFjpa+hFuFri/pfWYQPn6y5xlXKESOKYTDsJO
	4/XxLloFpb5o4ds/dEf/AtoHRTB4u+/JhEzPxCOWsAlWkbq4C26kLh9RN26/Zh8OB43g/krF26q
	S0AQ==
X-Received: by 2002:a05:6512:1315:b0:5c1:5974:8a54 with SMTP id 2adb3069b0e04-5c1bc6f6f1bmr10921757e87.5.1796157809565;
        Tue, 01 Dec 2026 12:43:29 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegclodz2eptmkr-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9cc7:5f2e:4be8:a88b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd064420sm9195357e87.71.2026.12.01.12.43.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:43:29 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: Amir Goldstein <amir73il@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Tue,  1 Dec 2026 22:43:28 +0200
Message-ID: <20261201204328.30892-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> However, a filesystem can only report a new flag after it has opted
> into masks, so if a new flag requires converting many filesystems,
> it may not be realistic to maintain the freeze rule.

For writable flags the freeze rule may hold if a filesystem can set
has_masks without first giving every FS_*_FL flag an xflag. The
FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
FS_IOC_SETFLAGS call that changes a flag with no xflag
(DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
read-modify-write request it got before masks. Every other set call
becomes a masked request, as in v3. With the fallback, ocfs2 sets
has_masks with only its five xflags, and all six of its other
FS_IOC_SETFLAGS flags still set and clear.

A new writable flag then needs only the masked ->fileattr_set() of each
filesystem that adds it. That filesystem sees which flags the caller
named, so it can tell a change from a bit the VFS carried over, which a
get_only_masks filesystem, fed read-modify-write requests, cannot.

My last mail said get_only_masks lets the may-share series drop the
fallback. For read-only flags it does; for writable ones the fallback
still seems needed. Could v4 take the fallback alongside get_only_masks?
On top of your diff its condition becomes
"fs_has_masks && !(...)" in fileattr_set_convert().

With both applied and ocfs2 setting has_masks, not get_only_masks, all
my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
your diff (zero rw_mask returning -EINVAL as in your tree), the
mask_to_rmw line from my last mail, the fallback and the rest of the
may-share series; x86_64 under QEMU.

Thanks,
Lauri
