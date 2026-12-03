Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317898;
	b=HUd3Y4cp3I5XnHtMnEL+YfQYnmFph+92Gk+RPcrnGMmkz1FArotk4rtLnBwGgGSE2pXQ
	 apvCdSArP+zYiDAgSInYyfj7d5yiZLWzcpY6d8g9pCsNJc6dsgiK5u+reiI4tuX7XX/Ut
	 zk8i3VkQU2mwWWn3ny8oMNia1Pqtd6uXdAywk60j6iRj0/wkUgxWGnCgy1rp9rEJnh8hv
	 oJu+z3YBAqJKjhDYIjpBxAe0xgYyKNob8Ug8Asyf/bFZ5NRAofMRVxWVsWrUoA021hgXb
	 DenvmmEkr9E6lju3AvrSxWqzUQUEoKd31DMsDlFWkx0YQRVMNeTJTK7ckOhxp9WSqLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=7eWqhoFKAx3x6W1xkPvQbiIy/eAXO8jDr/UuqEOEPkQ=;
	b=ZUZ4k+iU2ioJwAVnpNPhpbMvu4kmhua2r1l3xj+T867ZbdWuVlauvVwDWK9MM1Tt+X5r
	 /qdBH9STfO64tVvmgQGdtjF2RgmsxfRABkFjNAP8KBh4P7Zps0et1154GxjCFX7iJmbfr
	 ohkZtl06FnG/lHL4WxGMpiCGGJVNAE8wN7BLGCERSPxC6Iooh7vn12oH5PyHxMyeSayjb
	 tlcduVT+aJHXpxpcIVPJn+7M8OpyZV4/Xycj1wBq20Kw2rbGKtcm+QTeLbQ79W1gqWb0u
	 cGxfRo25J/2PNRcKcysY1unDLthGGQVnIj/cCVJudepBmpogdeK41HxgtzDTlE+nVmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=N5MJykUQ;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79A7606A685
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 17:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79A7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=N5MJykUQ
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8629ef8613aso36520a34.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 09:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796317897; x=1796922697; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eWqhoFKAx3x6W1xkPvQbiIy/eAXO8jDr/UuqEOEPkQ=;
        b=N5MJykUQGi7ObzzJPbvp15kDYZsQLMTGgj/FN13+GZi+InhuwQuxujl/Zt6HTIO+sG
         DK5Dis3R6jfinLiftVje8MsGDIpJnQ/cw7o16/F+KVMRdlaWnJ2dysnFFABTlrgIGc33
         cCkcVaGqjK4q05aiFGNXGV0XeLlMamGi9aB/tHntocZTAISjd8z0S9VBXxys4u8vL/gu
         onda9c4a3ZsH8wXJEjndEJVor513J9LQXvEmJkSYrsmuAqiNYLKYOJ8yOAFEr31Kd504
         MHDlaAH9RlF/mFg8UlsC3HjImstJrQUZlrxGEY7ou5CeJR0Ag4cqNow8faE3rAGqlP+b
         AWDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317897; x=1796922697;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7eWqhoFKAx3x6W1xkPvQbiIy/eAXO8jDr/UuqEOEPkQ=;
        b=nPhIiTkK8HOk9xvmhZRiqZ6XvKxVvVL6arsS5uJWtanjkj3ij4cjg+e+aOvzTGYDtn
         G2Uhnctp0IVvMO15xaYVfI9Cc5+KNxFfbUsJJBX65G19JOUJ+2rkpVZH08mp9vkhqrXW
         lA2MdzDx+Ifk28+OYuD/m1ZuhSJHPl8b93BHkuxm8enU3xu49rUiSUQq531gc6x+24bj
         AI7sCE8nrqDbjx10yv2pInZIznV8EmGFziMT47Et9qQSL0/Fe5FWSRyCi/btXG24uUgr
         /DAor6eTGiBsLiF7RkYSlOVpeMogn+XGv6u+qpFOarUyIS3QfmJ+sEsah+XASoF1+DoS
         LhAw==
X-Forwarded-Encrypted: i=1; AL+hErEoUXP9VGtVp/73pQJ7TkAsPsVWUoE6yOHJkGS5eB/mXrvt1zlmWLl7OJMIZw8/Rg2rBgOWXYyX6xHZqB8H@vger.kernel.org
X-Gm-Message-State: APuU4Z/jpdAemL82r6XYJkwZodAkBUikpP4n4UJkCG+lPmlKXRsNRosS
	IJ3pi8OlDZDr8FDiYE0gp1hNe/2AUQxb5bn7tts5pvlLEY31I6jlYA1fMdyFWkW9W18=
X-Gm-Gg: AZFdTZdOLxmskAjkqZ05Aooq+R6gyvwOM3aiHhzv4O1ejQu+ciC8ijwQ90pdY4ZCrdg
	b3ZZuAoux6CPk5GxVJsNhx3tGPaLpt9ms/WGtc1akjkEOEvY+ZSLYezHdrEjvNyFRTBtJsLvSwE
	TMZ/ST1fFUcWRNoXX+LkmdRITRIXuH7rbc7EOExIjOCbu4CoDHoOcJkbBSYcji8O2sMIJPEriW9
	Gcc4FHwlbFRopjMwpEsn4p4WT3+abnbe4jycj2K2MipboVf2xE1SVlOnk1tyMmn3FH+p226dQVb
	+YkcXJSvDIHZhQN7C1zrb51xa38R8q3vReB+W3KmvluMT8hSekdDucccb7/HNpXY2QlYQqIm9Pz
	+m0SQWg/ROTZZ0f4H+vIgP1nQurKHFoy3kbLEaeOZYhwfyFVeGZdUT5pJmdIFe660R2rU26+cjj
	81z3LGiGsTMH8+sLQ8YgY0r9nWz/PCfo//EYPzuq8uOIRdkVP/8wHIQdMhsZQW1ElU6jCjRFD9z
	5+Uc5Gr17Up10n69G8P/53ekUpdeGHYzb2AIFjmc0fCHxi+D3bYnXkxuFa6msMvyTqIb+ov48tF
	Dfkc4Il5YO7csasWixUegYbxZ20Rro1XqPd6sIMfd7VXjazjhXkI/7SoP8NAZPCkcjZMUQ==
X-Received: by 2002:a05:6820:c5c2:10b0:6d7:a13d:fd7b with SMTP id 006d021491bc7-71b3942fc1cmr24442449eaf.28.1796317896596;
        Thu, 03 Dec 2026 09:11:36 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0747asm215107eaf.2.2026.12.03.09.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:11:34 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
 Thomas Haynes <loghyr@gmail.com>,
 Linux NFS Mailing List <linux-nfs@vger.kernel.org>
Subject: Re: support for RT data checksums v2
Date: Thu, 03 Dec 2026 12:11:32 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <049F10AB-3AA6-4EE7-B521-A773456C94B8@hammerspace.com>
In-Reply-To: <20261104085929.317544-1-hch@lst.de>
References: <20261104085929.317544-1-hch@lst.de>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 4 Nov 2026, at 3:57, Christoph Hellwig wrote:
>  - exposing the checksum to userspace through io_uring with
>    IORING_RW_ATTR_FLAG_PI.  A prototype of this exists, but it needs
>    a bit more rework of common code than I'd like for the initial
>    review.

knfsd could use this too, as a pNFS data server.

The flexfiles v2 draft (draft-haynes-nfsv4-flexfiles-v2, Tom's on Cc)
has the client checksum each chunk it writes to a data server, and the
data server stores that and hands it back on read.  crc32c is one of
the algorithms.  With rtcsum underneath, nfsd could pass the client's
crc down with the write and return the stored one on read.

nfsd does its I/O through a kiocb, so IOCB_HAS_METADATA and a struct
uio_meta would probably work if the file side takes it from any kiocb..
today only block/fops.c looks at it.  Is your rework headed that way,
or is the prototype tied to io_uring?

The draft's checksum covers a chunk header plus the payload, one per
chunk, so it doesn't line up with a per-block crc yet.  Do you already
know of constraints there? (one tuple per fs block, crc64 for >4k
blocks, alignment?)

Ben
