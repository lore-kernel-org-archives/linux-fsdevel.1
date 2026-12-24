Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106978;
	b=uZ6IHh270g//F8WJC9kWX1sHLeDBRTKI+eb+oVzfzDg1972d9pVb3v39O3ZWa2cM9BxB
	 FLJAmoE/7HQOXxVGZ1H2dYW/FJYPUAyUqNseOc/1K68fgwLUNreRdor/utvkqglPMNlEW
	 qJXNkVvS1BJ36FSHn/dNncT9XVMu44/+lE2wRtYCHvwSXVjgbEmKRSXrbx+9U6pZpa/SO
	 JXNoeeXeJau3NqqhgjQbLZJOOZWOK/tfq1ysYkXsICDSKifjqDhiDeTuMGDsxvfD9hfBN
	 fo5kIdSXDTIbo25EUmpepnXg6koTgYxAw/dwb2I5HSXIDGSEvPeS1GFVTCCW1Ugz1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
	b=lEUUGXJzTdCOFQruPC1qm9egmRpAgHyO80Vy7iW++jqT8b+oOxaK0pfcSN5swm59Xsxw
	 rSS0uKn3RcP3nJgfuvQ5MTc6QbLa4R4pRz1HL+yyC/FgabR8lh8VCktOgkE7bYrs+eSeX
	 fOG2fCFQrwVswHhPw94xlu+H7bFWGGs+IgTcC+HdSC0M42p2isHPVLD09g+nBQBC/MdeR
	 cIY+ElI7jP8DQr5T6gjwxpe5I2zd26Wum7kCeS52YVFZ4XwXAsWrn3EccFljyibpNB6Nn
	 9Id+2DEe0mo5tfKEYF/56wfzHUVUJqMa+YGpXP9w5YQKrMyKaUHWHGkFI29t08u40SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL5ovXRh;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5809E606A322
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 10:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5809E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL5ovXRh
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb68461a86so374222a91.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 02:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106978; x=1798711778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=YL5ovXRhhqea7b2UjO0GojEfr83L/qJzZOIN43lJuxWby56hPHAaNidvOhXAnAGXYt
         h8Y6ety0xerALLSK0mG6KWuWu0jEJRWCYb8GgLVQ70mxJlWvqT3NwtSR3O/ywLLqKx6T
         fHofy+TrhMMmprHEE12AOlU091bRbAJztUEYFO0w5spTfRJFov3EBi6+c2c9m9VlNSAj
         sdnlYmqRlYXbBnvvA81090Snbnj6fExvAp/kzJB47myfSUiDFo+mJK0fvEqMdft9OArY
         4FUTyah+0XbLcDl7JilpNBa7/p3f7+E2/JPxRns8jubOHTGYO1SRaZNJYTOUx0C2ZRFN
         7lcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106978; x=1798711778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=zB27oV43QSrxwa/V/q993XxMr3eVLzIdfe6gp6IoA8GdfyXTWWW4jfasa5SlkI1asH
         ro0OwQXoKTDzazz9/u/VdU2ywm/ncTQp8gcWu6qD+xMnZu6BYTBPv0Bwc0Wcqbg+raHF
         HarBCvRvgxEPTjVpF8nUqxxqx9VFCexOGmUfqQlBg9upK4pKsOkbD6MSZCewlIfmQzu4
         FwraapHrArAefCJDBtFbPEaTO0W98S9bT0PglYpHY2JHDRltLyKMxvdPQJDmh2hHSpzZ
         JVZAbUNyFSzjNTBwWuNDoZDQMzUnnnozP8V5Pie1Sws3yj0A6icquoEePlr4f+59i5ID
         tRcw==
X-Forwarded-Encrypted: i=1; AL+hErFPtdqFSUR6P3oy6E26j35Fc26kckaTgzKolk2wIXxhpTkPMQ/VRZ1zPkj+7dhPVygjw7RMfuuB903IWbO4@vger.kernel.org
X-Gm-Message-State: AB4q+uFxPkYQMhadum+Ozn4u9gSZPdgAGbAnTUs6V9EU7Jn3TYdRIWPg
	dNZrBA3vNUs0Okk4ft2SbjW+MV+rgodSthgdRzh++pObFTbaFXWEjIvi
X-Gm-Gg: AZFdTZd+pD7WrPq+eXppUaHhFfcz1U3OC/aUVbMvknE3Oxcr/mJdRo+G0bDzhZXDinN
	QweDltZWKJeqvSuoU07ubucFH4zDEgnuJxVhKQ07R5v/zuHLjM2HFr1coVu7czJ9qHPxYKGoawM
	Xnb2nbS2ihMkfBRdPd7wcn1RUaCIHzeWHcSh4E2SfYyIQyakPWBihDpKjtp/yOLkda5BOxT1iRX
	rU5+keQctIIoIxkQKA25ullg0ilIfc+0sSNVFw6dVZvQClQ5C1RXxl/YHxUMbG9usFRVZItXOU7
	XLQi1OZVJ1gG69lRr1qityCZtt1KAn/KJyCo9QzoiQK+7e2R+IyKGbafeG/Pw9ZY8GS47BnlPxG
	GTpHav9G9G5o1Mt9XvKl6CimDRjZpF5VfeNJoWngB+6CMEUy5V6jDEXk/hN3OGWTzuq9H0668VS
	k5LyShH2Q8lxKpsJVxYpgvwycShPJNj66TyEhuS6aaLneuuEbMfWc+i/NHvvmX/A4s8r2KHLOnF
	za9MP3aZNR3q9sjZ/CsOkge0U5RjosQ5p7kFriwaISQddQFlRrSFjBTdiHJ/43VOJ9Dn0vx1Kcr
	emTwhryq+Hg168hVInSwhHwjU3l39eR1OxfQQ5pWZc2+cVp2+QTe9rVwM3EBX6p8K4aS8BYmfaa
	q82axyIAu8Hha5Ht3ltCKOr/PkCzMufGRYxlEyAS9YcQ+xxcSqsqRo+2qTBPGx9glivmJpCPCTN
	bmSRnybQ==
X-Received: by 2002:a17:90b:3c02:b0:3bb:7067:14ba with SMTP id 98e67ed59e1d1-3bbbadf4261mr11906983a91.0.1798106977527;
        Thu, 24 Dec 2026 02:09:37 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm22247812a91.17.2026.12.24.02.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:09:36 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Date: Thu, 24 Dec 2026 18:08:59 +0800
Message-ID: <20261224100859.7555-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073038.GA9118@lst.de>
References: <20261218101202.241119-1-zwwe1f@gmail.com> <20261218101202.241119-2-zwwe1f@gmail.com> <20261222073038.GA9118@lst.de>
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

On Tue, Dec 22, 2026 at 08:30:38AM +0100, Christoph Hellwig wrote:
> > +	if (inode->i_mapping->a_ops->direct_IO)
> > +		stat->dio_mem_align = max(stat->dio_mem_align,
> > +					  stat->dio_offset_align);
> > +}
> > +EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
>
> This is wrong.  __blockdev_direct_IO and the ->direct_IO not quite method
> are deprecated.  I'm also not sure what the check is supposed to do in
> a function that should only be called on inodes that are supposed to
> support direct I/O anyway.

You're right, v2 drops the check. It was meant to tell the two paths
apart: __blockdev_direct_IO() needs memory aligned to the logical block
size, iomap only to the DMA alignment. A generic helper shouldn't care
about the old path.

In v2 the helper only reports what iomap needs, and only file systems
that use iomap call it. That leaves out the six from your July mail [1]
that still use blockdev_direct_IO(): affs, fat, hfs, hfsplus, jfs and
udf.

Should those six wait until they move to iomap, or report the logical
block size in their own ->getattr until then? If you have no
preference, they wait, and v2 only covers exfat, ext2, nilfs2 and
ntfs3.

[1] https://lore.kernel.org/r/20260710050744.GA6720@lst.de

Chung-Wei
