Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067884;
	b=AmfnOqpQYLgg7qWxRKDAMx4Obcyp83rYkcKsja1HX/Yz5qJOz4RgfHqAqHm83stLxOuP
	 lhzCUMAxPlR0XsigdiBHpW/5c2AAquLx6ruLjhY6XiBK+cJ3EKrzyY8JusEEQ9M9xmycC
	 6d72pb6/GnvYauhY2tXULwS/9iUpFu/XByuPtvQIIIjFSElPX8yWTcJ0TwnRGBJsfRaWt
	 4efQ8jSYBBinH5BTyGrFnGOKlmoWwCRvfReAorhtysuOjEUpOJ0U9LK6hu4cxsczwuYoK
	 PSUX9K46XuEWOO7pSi70UkoVITTpSOZetCtBfFEgQDuc5dhmbwIxO3cropy0BRtWaMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
	b=l8M5kg7GzeXTSj215eYIda/bE4B3qMXMnBtbJ8MOSQQ8elPSR/sa9hrlaNsh9EKNOLDD
	 /dnvrqjz9LNiRnPKWi+d6ZUob5VwDLPL4YYKrsT04e5XWT6coeK5YP6z3oVtZNfrVAdos
	 ONS7GSEa4tLTRBbKy0Kha/aPJl8QEL4MtZZtPxYULy7+zAozQ50jYRHSzrUU5sFgSCt8b
	 XLpli1lNb4fzYJEyO4HgfP+EoQsuzrNWPO6L6x+S+y2kbZFDTYCTc46krt36o5us5x62D
	 5ZT9WWy6IAN2WvEgamlY/dPp3tTNhVvzINLZKE6ev5jaZ08NWAlNHFrQ5xdq7wAvrBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/ex7EjK";
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CDD606A32D
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 19:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/ex7EjK
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae85add512so93981831fa.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 11:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067882; x=1796672682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=u/ex7EjKM7C1tp695lQ0hQqEx717PbIy4FwKfZp2plMIWCC1x/+klMCtUlSWFC9kuO
         EiBGUTbHrUmAilPLFX54YvvqbAWtxsFBJEPdRNOW8ZZZKHH/q8HpbO6gyqoq5wzbAuUm
         6El3/AmazS5PDFg1n176/BUwRLk2AqN2rLXzOI61gbVOf8YpjPIyVABPQLs9OsDl68m/
         4UaioNJSJ4luxtKzx2e5mw2FrxTttImI72cBx715BXIgt4AOonYOWYa532kvEkMNpEXj
         7yqzsyMfk/9XUZecxzF3tjO8de+M65k62LL0L2VNj+PbWBaqxOspiz41wwTW0pnot1vS
         g98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067882; x=1796672682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=mx84CdVWlrqC+qTe4CcEADnT7za+A63aHH2TZRsXShpwd/eLKP3NvJrMqmZL2Ysrsv
         o9uag+HSIuWEfpup/GkdlwPorWrBNOcf5Ri/uOherWEo4L1LZGzPtqMjDD2UWHbZem9C
         kKn2ctrfLKLkYqh/pLQJDPh6ipP5kg5R0XNhUk3UiDCnd/vzod2MsN+F1hYuCTvGgqeu
         GU0kQ4SLnxludjMGFbEuuj7LJI/JvACsPKVDw5y+dtDwYuuM10h3vEbKpUgONK8TUUOy
         cwG4L4VLR1EMY+FSDRd02sCNieWR93v3BsxFpT7gCNT8k9nO5bMrm42A9hPOM9MCcCQp
         XjdQ==
X-Forwarded-Encrypted: i=1; AL+hErH55A9dKp6M0cUxMxliocrZq9sC6hFQ2lKi7eTKBivQXli1Kx+TSxWQfS5ZDc/V0YF2yMlxO/Fyml7y3MiW@vger.kernel.org
X-Gm-Message-State: APuU4Z8LJMrA3Au9cEgn45ywaYja50XojyYww8whvqZX8dTKeEFRZPi1
	JdGTu1ElSBevL8fgSEz2GbPH/xIHiTnQrJ08OxD6EdZ/S29SiAhO3oOh
X-Gm-Gg: AZFdTZcGkt4NSPZ+lgMUMYvOM8U9DO62SxsFNGYw4jFILMGmLOUeL//Tfs+AYdRadMM
	WY1i4SlX9/Bl2u9Xq9Eu6MtxWvwTULaozkg/THBhdsKNUpA9QX4Bx4rvAKKhwJ8qwCEgDC03m7A
	SejH8+TI3/z35qzUSufXqrpN3hB9vJb4iOzL5egDCnHigWgp9fsJOpj6RRzaJykALAkVGTOzhHX
	LSg74/kziYO/VvZYWWdZzRohMK+yg6tVzNV47LH9xMQXInfH3AvRUcP7WqWVdTBMKDnkF5f8wKV
	0C71Wky+29ijkf6vMb+RV87n2/o7fQRDN3fS7A2s7W7XNeW+vtvuOQcwfoswBeC4qx3Kh9mGP3J
	hoSzqoIe5OGU1DZbF3NdQRwRh3ovnBFx8cYG4rn/soCuayQ6UcBdxjr4dQMHL7aM2kJG8PbR0X7
	u/6l5+NPsqY9yeV2/FZ8ur9YnH8WZRU4FL20KHkisf71L9doJ/KBEXUCvLAC99o5XarPMALgfvl
	C++Ta43xNS551E8k1l2RDkXG1y/oVRy2of83Z/PGc+HGv0QoRzQ2F7av0r9rp+xDO1Ko/E7p+X1
	Vy2sbNlX+RPZElQKk4WdTQt7URFSUepxa8JKcZ/yv7tEINIE6Tip4J9uwoqWLJ2FSvHKUUEvT9h
	IYS6L6Tm1eW/xdO0nBuzLAGABLixqPq2ep7HJuPYxrMwsMGflVr0GZGPx030=
X-Received: by 2002:a2e:a805:0:b0:3aa:f8c7:d10f with SMTP id 38308e7fff4ca-3ae7f8d52a9mr93907481fa.3.1796067881691;
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegc87delgtevwp-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9c18:5f1f:cf38:e609])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afa4fd8fe9sm40821241fa.2.2026.11.30.11.44.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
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
	Amir Goldstein <amir73il@gmail.com>,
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
Date: Mon, 30 Nov 2026 21:44:35 +0200
Message-ID: <20261130194435.61572-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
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

On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
> Hi, can you try with this diff and setting both get_only_masks and
> has_masks to true in ocfs2's code?

Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
flags again, so the may-share series can drop its VFS patch.

One case broke: on a reflinked ocfs2 file, file_setattr() with
AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
old_ma->fsx_xflags, which then include the read-only may-share bit. That
bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
where fileattr_has_fsx() rejects the request.

Could you fold something like this into v4?

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
 	/* RMW filesystems expect to not have any globally read-only flag. */
 	new_xflags &= ~FS_XFLAG_RDONLY_MASK;
+	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
+	new_xflags &= FS_XFLAGS_MASK | FS_XFLAG_PROJID;
 
 	new_flags = xflags_to_flags(new_xflags);

PROJID stays because the code below reads it before stripping it.

With that line added, all my checks pass on xfs, ocfs2, overlayfs
metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
rw_mask returning -EINVAL as in your tree), the may-share series
without its VFS patch; x86_64 under QEMU.

Thanks,
Lauri
