Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899621;
	b=ZHVYhf/0Lz8WThXmPNhkHCnbtwClAtgML8PFAACQAgVg50K6wuxvn+73qKN8EWAsD0zk
	 fEma1CvQqSYTbZ1B4TMrGV4mmbLW4FSztcbbGe6tEzKKpPEJj9BUJprR1Se6ABzVeM1bm
	 8JmPCYmMdv7z5k0UqEG5FM7Ui57nuwuMar6GBmNV6RG0ZT/ch4ObKBiP5oBFvuqMvSf3d
	 p1Bacmwezd58xKKqx2mR8YOq7VnMduPdYdiCsTDWDaZArAGiPRiBid5lkKvAGUIZjl08P
	 uUIbXWIMOKg5P8Re+nlIhzG372k7w45qe6e3buxEhLVtxd+TZ96eGOTtbCND9pAOeIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
	b=GCu/DJ662jRmGb8TnU1Q6fADTs/OGZMwsGsu8pMdo+E9ZFrmUWi9HDuwxiaaUDFqdWc/
	 pKgxFSVezCKFfWoa5lCPN9aSidClBqlhJJ8Ig5NCvpJzioO4wyqQOHq3z2R4RDUeMoF1V
	 9y14j9VZ7XipUHrO2kcFrj9bItocjNDBQDOCAtRl/K90oi2Gukym2S7PWhZSkecYmJuP/
	 rqBWKA3iDiTbPUJOYd+MoA49m/KqMc2vFYasoZQWKug8Tn3hfvB5BP7jGzJWO062w+e4p
	 WwxDbT4ZxjyS/0ib2B/q6lGrUv26mX2W/rXrrKvmtf1bwV7vX8n9rE0AljF5byivszA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0omahgN;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0671606A327
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 10:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0671606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d0omahgN
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1525052a1so917792a12.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 02:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899620; x=1797504420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
        b=d0omahgNTlKmhAhtT7/FaiuKnAlspgVPd98zD/RAU4f4MxBvf9M5wHYylwNM6QGFua
         NptQU4t3AawJCGXKFaPQKkix0JLixVcs9WQsmfKehpST87SHvdpccnhMZGsUSZlja3Ks
         5gBedyc7t8N6lZZqHDMjdD4VXC6iDXwInEH88X3y2Fr4F34evDrxchmYW17fVmIrCvZu
         OmzRb/Eus/8LuyAgGEyZKboLjkxdM1gIWPdVES8yLc3dS6zGAgEwipJpQ3vGFsBgrCv8
         AbzU8eXxBdJ9pntcw0YfzBEa03BCy1FUmAm7iGFDG3ZVyJ88zJHW7Xxk1exhagoWIh4V
         igew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899620; x=1797504420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9PLvh4DlWIPGyPYz4qHTyI7tkgwKIf+/7O9zMDGWJ38=;
        b=Yo1nDtVffrsCdjGYzbyYom/15s73htz+rLXr0hzLuysqrU7zrnhMHEhPu+k4OwH9NV
         RBuiiZPw0dMm2qIY1RCQT5mIPz/rdP4oSCffdB/cIRWcsSVaE+6WNMFjiuA1XOr3CU2u
         B47ObUCzso+ycnAHx3M3UoRbi92EGkvwH1zYMaAzVw48x3J3Fpy8y3Jx588lRwLJVAVb
         g5uVTCXxkTAenNdYnufXED0WIz2/Qm/icJZCoFgtKlgjO1pfHkfvgNHF4xWHkyJwPitD
         4xWn1xnV8d6ofgl8yVF+W9hA+LxgL3IKHIalXK8+X0IZHF3LV3gAdezebs9zk6oyeyKU
         F/AA==
X-Forwarded-Encrypted: i=1; AL+hErGKShFAA1JfO3radrHR4Iw9bS9G1HleOS87xkS6rtZ51xE6nIlPGCPlGEVrnI3rFpHk3jgDNXEa4FJVjKUA@vger.kernel.org
X-Gm-Message-State: AB4q+uFkB4nl7hD2xozfhnKuio0DCoo5iEcSCD+swhPNzLN+7PkdBQbF
	aj9ymdcof051T6BgZuGMTTgxh9Ezx64BdfYpzfyrv0gF47wRZojfgg4k
X-Gm-Gg: AZFdTZeGrPXthV5BR8qy7JcWoZpUvhc2Gke3KT54W6ndwr2dgZGyZ8QPbSgLwbp3Gti
	+cV6uutLZLuoFP3cYzbCLidCSjrpTFkOCm0KnEk6KhRszkVdoC4b1Y7A5EOl3iij+2bCRsz7S9f
	80/Jnt59nOMk72srOPKSLL0vlCTmWPgW6zreSiVB+87ciyqhOv/S6GQCCv2ZkAU8S9BcPYUpWJ1
	e6OntAV7Bn97F2T5GncBOzse3uhnq7W/K5edum9I6nu5mZu7GroepBbeyN21KlP4jHuIj2eKnM2
	GFJ7qF1lbNlQBUE/T8Tn4+Q3bylBLpbF+YDWRXsMfTZ+awtW4n89TaT6wJiPLLxx84aWaW4olyg
	KHyaqrwMxMiE5g0EoJUKp3BIQb5infIZHNl0qbHgNxokf97lqVQ0BL1EKplr2d+niFuJN76zLY9
	ogwLkUDecBMOCC0CJH6hkQcvFk/Pwz1G82yd3hkEj6vNKJ6PJItGIEW76T5aOHyvFZyIALhMP82
	MRTijKLc8fv+wiPFJQw2hJK3IPki9HAxTybY6Z8cSXkVxzDgceyvaBihYc2ohHoQtpTqjfFgw4Q
	xREELWfDQxJOrpjAHMLh+06pXm3OnvQNLHIQ6fTequCE89LlqpA8kj5nXki2in5TzuzPn2ykqct
	nKep9yKbOsgWY+XQB
X-Received: by 2002:a17:90b:562f:b0:3ac:17c:6e89 with SMTP id 98e67ed59e1d1-3b86f596ff6mr5094674a91.19.1796899620027;
        Thu, 10 Dec 2026 02:47:00 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a055f9casm2932479a91.14.2026.12.10.02.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:46:59 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: David Crawshaw <david@exe.dev>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] fuse: fix data loss when writeback races a write-through extending write
Date: Thu, 10 Dec 2026 18:46:20 +0800
Message-ID: <20261210104620.2316004-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
References: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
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

I ran v2 on v7.4-rc6 in QEMU (TCG, 2 CPUs) on x86_64 (q35) and ARM32
(ast2600-evb, Cortex-A7), with the same kernel config as for v1.

Passes out of 50 runs of write_extend_eof_test (v2 version) per kernel,
"base" being v7.4-rc6 without the series:

                                       x86_64          ARM32
                                       base   v2       base   v2
  extend_beside_writeback              0      50       0      50
  extend_beside_writeback_multipage    50     50       50     50
  each of the five older cases         50     50       50     50

None of these 200 runs hung. On the v1 kernel (not in the table),
extend_beside_writeback_multipage is terminated by the harness
timeout on both architectures (one run each) while the other cases
pass, so the new case does catch the v1 deadlock.

The big_writes reproducer from my v1 reply (two dirty pages, EOF in
page 1, sync_file_range() against pwrite() past EOF) now runs 5 of 5
runs of 15 s to the end on v2 on both architectures (about 10,400
writes per run on x86_64, 4,600 on ARM32); v1 hung there.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # x86_64 and ARM32 QEMU

--
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
