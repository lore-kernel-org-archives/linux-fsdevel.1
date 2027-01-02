Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903850;
	b=2MwXMrFpuyKGJ0bECNkAlkq+tEt/BiOXgPBEnrvBfg2ph0OdESJmOKXwKjjQVeiZPfbx
	 /hCH75gb97/zIWSXQq8OgLKSRO8p6FDN6QoRIBWhPG9vZJNcRI1ctrtsld/9DTA79OwBy
	 yGOTX8YpGVccSKJcrgh98wOE4PkafwGctQdGprjx4pOQlzrbgU7en7HQySxCmXez/WGQx
	 HnFZ/R4P2OhbW0LkLQigJXdpiAvtmRaXk8fe7esYqrMG8wMOf+EukYqhJ4YOzamHDa0cC
	 4pLJWXCkJMfhKY0oNheSOatesyFyhND7AnEz683y3dGV7UT2+74C8wu6ZLriZkJn2bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903850;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=6yMxFi2YEpJOdD8r+d8Y9dpux6YAlz/cqd5bRGSuGuM=;
	b=yt2Bozk6lEt4b8wZBsi3FeLMk+nkyMKUNTJRjoQ10tsFp93y8jOHn94Kjy0XMReXX4qQ
	 YlV6yGc+rJ4S4cBebLP+tLd1B3JaTV4ueVZaWBdz8jnUwrFLUxMrgZdfmjlfnrIYmeaav
	 8mw+p5hykx68WCVI0Fn8pAdql3Di6XRTGnzdiyjEbo8Uhpq9J5KMvGCBtXDy1avbrUYpi
	 HaS4X/wOz0FpqV3ewLSKm1fdT9wpOcsNxpdniiHifb9OKzhJOI+HcjH9iWKNToQRETC/e
	 fSIrypYcdQ9pPZSme4pnjbFFq0FfWlev8KriOAL8dMRnSem46kt0Ssgf0QWzFd9EH6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+I0m2o0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95F7606A698;
	Sat,  2 Jan 2027 15:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+I0m2o0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903850;
	b=RSHQWN8CMtkWs+2OnOHOklDrNAoHeSskvGvCm6t0hSBe40kzPsSU3/lXuRx214uFHgvN
	 WYnT3JT8qAU/JUWqPqEb8Wz1TxtO2if1jq/y47vNK4g3zJf9d3NQzOTTd4AV3owkJfbo9
	 tX+zz5jA5pK3Z3WLbdGzvj/vxafX40EAJrcdvlflmyYShzgCgCFs3wx9Nbt1CSMgKIAI2
	 wEqbvhhjfWUhPuoa1BQ8ZlNTqizopr9gF5TQW2AhYrq5Z25lbcReXPoKxx0FRQghvVvjm
	 kx49/x3OgMNNl9g43HCSWNh3+cL1IlqvQvHXcP3aPcELBMlgtnC3FW+EpAjuV654t8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903850;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6yMxFi2YEpJOdD8r+d8Y9dpux6YAlz/cqd5bRGSuGuM=;
	b=nW449VQgaNMhWRWPbAk7L0Vz5tS2XfikpfoVg3X5tM/5vLJCkoHqJnT7IKNBpDUJ2pIf
	 8Y2zA570ZcGfWQ9gRpJTzx7dsVswKgPUeeztr79UNGg0DnihNd7hUSYpjKDKupsogbq+L
	 XoTggUXNQ7+e9x67I/aUV5eLS/jOXRtrsBuo16qAPSBrzVxbg46YJ+yK+JZ2NwT3n5+EU
	 63iQw1jbaKRMox+V/WtNYo/7bzzkMgRo9Xngp4csgsbMfaG4hcahkmUDTWfpbBeeG9YEj
	 BN72jVazXAYQrbwc7T8rNhPZQA/slN0EJdQocQ5b556ldHrGhNUGLjFEIEW9xbHdpwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 046AF1F031E3;
	Sat,  2 Jan 2027 15:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903850;
	bh=6yMxFi2YEpJOdD8r+d8Y9dpux6YAlz/cqd5bRGSuGuM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Z+I0m2o0oc+QO0bDNdC7CvTBYYO2stHLWplzve183edpI/8+5KsDVSDcXTH8k1jC5
	 3z1a2n5e7cinc1/pmBA2Jo2o0OjQ2Wxy0Lv74/lEfj/Td4Ib8x8Cy3vAb9tHmy82r3
	 tJttkq+Ahb6iSFrYEHXeurB2y3qYTlDomooXWsjQy2QLJIXWOboNXlZn4Q9bJjXLes
	 MwC8PJP0f2mbFMlKLxDXRetDJA5fW0jlAhzYkjV4LOqLcfIXtlYgYK/dEfrKrET9AL
	 ijUapcJCfD5dfOvgQHy9b3UWBimcMQT8y34fH+KnBuq3Bnt/PePilxrlbptQY3xRuq
	 r2NvdXPt9GUeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C52E5960C;
	Sat,  2 Jan 2027 15:30:49 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Subject: [PATCH 7.3.y 00/11] exfat: fix data loss in mmap, buffered and
 direct writes
Date: Sat, 02 Jan 2027 15:30:45 +0000
Message-Id: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAwAf2Xk2Yy0Q6L+iuyhrqlGZJOmysbYv
 1v18Q7uVjDJKganZoUsbzWdxgpu18BwC+NVUGNl8OSZHHmUOYWCMZSAj8kMGTtcMCZmd9yT0MF
 DbZ9Zks6/7xm47doF+r+21+UuQ/k+Yds+mGkqeoAAAAA=
X-Change-ID: 20270102-exfat-data-loss-7-3-y-df771950e082
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sasha Levin <sashal@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, 
 Youling Tang <tangyouling@kylinos.cn>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Christian Brauner <brauner@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, exfat@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Petr Vorel <pvorel@suse.cz>, 
 Artur Serhieiev <as211303@gmail.com>, Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903848; l=2611;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=mP2lPZAIsF3MRoqPeKAz+2QrToKLRbi+s1YzYdOrJ6A=;
 b=Z922bSvB18jGSBjEhbygstRI0pVn+KQ+buhAe1e55RQAZDkLIg+nZT/cjkG6u+RVZlq4zOW9L
 CmgmqjAgAnOA9p7sQSGObpUuMuQGpgiq7srjWxn1hYpCRjq2gpnT9u8
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

Hello,

This is the 7.3.y version of the series "exfat: fix data loss in mmap,
buffered and direct writes" for 7.4.y. The problem is described there,
together with the test program.

Pages lost in three runs of that program, QEMU, 4 CPUs:

  7.3.11                      74, 1127, 634
  7.3.11 with this series      0,    0,   0

15 of my 32 tests fail on 7.3.11. With the series all pass, with 4K,
32K and 128K clusters and with KASAN and lockdep.

How it differs from the mainline commits:

- Patch 1 is already in 7.4. Patch 9 changes the function it adds.
  Sasha posted the same patch for 7.3 on 21 December.
- Patches 8, 9 and 11 pass struct iomap_ops, because 7.3 does not have
  9e8fc16dc6b4 ("iomap: pass iomap_iter_next_fn directly instead of
  struct iomap_ops").
- The rest differ only in context.

Please take it only together with the 7.4.y series. fs/iomap and
fs/exfat build after each patch. Patches 3, 8, 9 and 11 are over the
100 line limit.

I used an AI assistant (Claude Code) to adapt patches 8, 9 and 11, to
write the tests and to draft this letter. The numbers are from real
runs.

---
Chi Zhiling (4):
      iomap: export iomap_bio_read_folio_range_sync()
      exfat: drain dirty pages after forced shutdown
      exfat: increase VDL before unlocking initialized folios
      exfat: zero invalid VDL tails in buffered and direct reads

Christian Brauner (2):
      exfat: keep the current mount options on remount
      exfat: don't set SB_RDONLY after filesystem errors

Namjae Jeon (3):
      exfat: map allocated extents for swap activation
      exfat: serialize file expansion with mmap write faults
      exfat: coordinate direct writes with mmap faults

Youling Tang (2):
      exfat: fix iomap mapping when writeback races with truncate
      exfat: don't map EXFAT_EOF_CLUSTER as a physical cluster

 fs/exfat/exfat_fs.h   |  21 ++-
 fs/exfat/fatent.c     |   6 +-
 fs/exfat/file.c       | 481 ++++++++++++++++++++++++++++++++++++++------------
 fs/exfat/inode.c      |  43 +++--
 fs/exfat/iomap.c      | 419 ++++++++++++++++++++++++++++++-------------
 fs/exfat/iomap.h      |  12 +-
 fs/exfat/misc.c       |  20 ++-
 fs/exfat/namei.c      |  27 +--
 fs/exfat/super.c      |  41 +++--
 fs/iomap/bio.c        |   1 +
 fs/iomap/internal.h   |  12 --
 include/linux/iomap.h |   9 +
 12 files changed, 784 insertions(+), 308 deletions(-)
---
base-commit: 5e357b17c0c27529e0b1b9f1cf9abac3050b4d6f
change-id: 20270102-exfat-data-loss-7-3-y-df771950e082

Best regards,
--  
Artur Serhieiev <as211303@gmail.com>


