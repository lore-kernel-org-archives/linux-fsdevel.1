Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154907;
	b=tlSejUzjspdpdFGPTlxwkqBnt+yxB/JYq0uUXdtLQ4iqpcSzPmWVs57MT29bi23vM06L
	 /dYjqzsKZIYyfxBD9JgbY5MJCiUroULJ+k4FZFgz1eviMOQKZSwOT0UDWR41ocxhaBkce
	 fZvqMWBIBxel9YujZDplIstVM/48KZ+QU1Oh+d/xvSQuSkBnOm3DAGDhi/+t4x+LOwrLq
	 k/XwoXrtNXY71+yMKxgFCH9WMaPKB+Q3ZBROlMhs+5TJzOXx2wnwFRSfXW1UPp4hmO1kY
	 piQORxx9nJU/obrI6vq+YsHf/+IGhu4tyPVUv2TVwjQSq2WZk7ZMIVyhqqhug+E+kew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wUmLMaDR7T92rsZhdSRWfZ7K8i1yRDoFeMh/bQ5q1HE=;
	b=c+flGgEsKyQRqd6ip26yMBAjvX6pwMEEACaFZ3kLFFJtweU2Z2A7oy10/4bdVY2cHRyX
	 LO0ZQizx56JbnUQ63L8NTv1j6pQRGgb8T3dVzCPvDOQGyHio0D42iIDZtVzxWlt8720+Y
	 9TGExvaieVAsvXb3f9LMbF93LRv4rKkmLcp2gBvCMDopz8N+2aYtiOSY29EHwIYpz77D2
	 QQo/ewqWvAvFz8q96P5r3LN1qB2fQ8ZJF2CmJYLmeBUp4do9zggV/ZaN/MmjzF16/Ao0g
	 nX2ttR3Y5fLX+wIjO2bAgVbo0tmDRDnpJ9sr5lgyEJ7vWCnC7/SeOB2g+iapuFrnL0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pVFq9/xO";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238D3606A322
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 19:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 238D3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVFq9/xO
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a42b34e930so10813057f8f.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 11:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154905; x=1796759705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wUmLMaDR7T92rsZhdSRWfZ7K8i1yRDoFeMh/bQ5q1HE=;
        b=pVFq9/xOIjegv4178MkKtK+o523jer9FCyT2iDYjSk1OQjBZKdmhBAez7H8ChP3Prb
         S1FTMDfEBXNvW1ycmRubD1kzQW7KxeKSJvMi1V6oBySggDZIiV2jL2MwAPCA9kimYNv3
         AUo8UykjxS39FOqnI3cLCB+K+6FxNQk6VhCol9Ezi3NL/0nErGoqixu91NoVK8Ilhheg
         hYSc7xl/7ApYzUG2XOHOEb0okyW1hEF3GEgQMefSCZ2zFurFGE/lqEohS0HRV+9PuJr9
         iGO23i5TdQQeSfhPmlBqsa7vQrbeE0VKESz3uOpEqCvWdahMt+W1j5onvFwMMRB+0t6Y
         4VzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154905; x=1796759705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUmLMaDR7T92rsZhdSRWfZ7K8i1yRDoFeMh/bQ5q1HE=;
        b=nLOj+qVLxuXmDFq928yA1j/WwGzwP3dLWaHhFSJJdLP0VXvxY0fEr/6yOJuzZdLhmh
         jhScJKA+yQSZLITGU4EOi3XUNybZn3Bx5Tz0yFF5THuWPnukZSyWe7AEFFzF9feLWFR2
         MB1xFv0POCk39I6vM4KzJxmAGb38+53h6NWLFNhXK/+eRgpMrVEHdWk3WQ7QHWnPPacp
         F8InSUh8sxNc71glBC+j3llxthVz87ylE9gqMliTnUfMwdu556AML1MnxI0WqOOMfpmv
         MNtXYVo8aqXrJDvI6Iqa/2Xs9Oi7oqfDheWIcpgnlsINnWqGrIA8YEm6qPIM8qXbuefq
         muKQ==
X-Forwarded-Encrypted: i=1; AL+hErF2TSdfd9UBmndc4MDH648zijvTxkNzPCQ0IUP88hh0R4BBjrJJ5LEZBO4cmsJaW1ni5LDP3OYemx6VsTb5@vger.kernel.org
X-Gm-Message-State: APuU4Z/LpcCNEvpr3FZxOqmZZdeMndsGWcJi+QvhGBZTynkFMYRocVaI
	cK85qAP2RwaZtlY3WqyEF2Fkui+nKsrrRgwYjx71piXihYPDITHHCAGV
X-Gm-Gg: AZFdTZdq1osVDvvP06c+9peGTYKWWbvoVUUjR8RwbmbMubAJI2JUYJ2NbP5g5yKKJLs
	6cw4LrUqCuMeCHsIitRGV/dkRUvNrBnI9LBcMChrqraWuA3rZZNPqhjZ3UIF2PUdRiPcL9lkpa4
	saaHznGa3ExuB9o6lWDWydI1dTL1dCCN9/LBNMyK7KjhOElYT4ZtvrkxgWfEo2PpX9szWyqsEOW
	NmxBnGL8OgR+R1Cmofo/lCIcuy0mrXVHSHS9fCbSucqMCaTs6L6eAEwP7cYn8lfS+NAQb1KFd9j
	nKp3bUKT21fZ+Xc0ZkkLMT6R7UEPx2Nm96agN52stJ12PoMREEA39bFvbbG69WblPxc2q6fXk1+
	c2Lv0re5iIUGwGxERdEZYunu7B4cuV7x3zz05yZFBlZsRQOMRTd0mmxtXAmIJJ6lfMieZF+ph5f
	gEeaJ32nPkNFw2HbnajPxGkz1r+1hPwZuj/NON5sxDGhC4hiv7W9IaW5xl+Xt2bsiSb1L5ATDX8
	9PlYpZ0068leFnud8Dpw/aIWREO7UtNTJkShSusq+VetoJ57mr9xxoVXQMu7ZnPG+MzNPUvT+wx
	CW3ZCLU4H1dlwghIfIBOsy25j2n1VO65Zo+KFh7UAr54Y3vuDHnEK0TcUQU2IXeve9Rq22c4lyw
	XC6RFBw/xoaLwjFVXDeDTufMiIx6Vr4HXKKT1rMdpHNuXn2XgtytkRI10KFiI1SrBQ160G14d
X-Received: by 2002:a05:6000:4812:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4abb57f6e95mr72061446f8f.49.1796154905420;
        Tue, 01 Dec 2026 11:55:05 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([105.102.216.123])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4bef07f9e0dsm23815865f8f.53.2026.12.01.11.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:55:05 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: brauner@kernel.org
Cc: dhowells@redhat.com,
	drifabdelmalekmohamedsaid@gmail.com,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netfs@lists.linux.dev
Subject: Re: cachefiles: cache objects get created on a frozen cache filesystem
Date: Tue,  1 Dec 2026 20:55:04 +0100
Message-ID: <20261201195504.11066-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-gebinde-kurzreisen-machwerk-7c9ac263203c@brauner>
References: <20261201-gebinde-kurzreisen-machwerk-7c9ac263203c@brauner>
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

Hello, 

I sent a patch for freeze protection in cachefiles, here is the link:
https://lore.kernel.org/all/20261201194842.10572-1-drifabdelmalekmohamedsaid@gmail.com/

> Sounds fine. It's the same pattern as for ecryptfs and as the xattr
> helpers already do since 80887f316729: take mnt_want_write(cache->mnt)
> before the parent's inode lock and drop it after. The call sites I know
> of are:
>
> - kernel_tmpfile_open() in cachefiles_create_tmpfile()
> - vfs_mkdir() in cachefiles_get_directory()
> - vfs_rename() in cachefiles_bury_object()
> - vfs_unlink() in cachefiles_unlink()
> - vfs_link() in cachefiles_commit_tmpfile()
>
> Please double check that there aren't any others.

It's not entirely like that, because, as i specified in commit message
of the patch, some functions like cachefiles_bury_object and cachefiles_unlink
assume the inode lock is already taken, so freeze protection is added to their
callers.

Christian, you can also check the patch for ecryptfs fixes here:
https://lore.kernel.org/all/20261127195500.1414-1-drifabdelmalekmohamedsaid@gmail.com/

Cordially
