Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147036;
	b=CtnT25yod3jPHyEVEF2eS/3k0jKDXgSfdASGK59mpdeeOjjTI8sXKLweuJQ6lv3wt/xG
	 oFOkvdJFWq4j3YvgagQXmtWb5ntBlBxuPmJADHPCZCF+PUzqxPnXtU7Fszg7UCHbzgk/M
	 +J4l6wmTevPonQb9Z0wUXLtei1DebOY5z21hI3rnXRTmXtGnyRXbir2OnkOrbg7XtnHFI
	 UwAaDrxnbPgdxaU3a/npx2Kz3xFyS9ux1Z/gBWlQcmIptep0FoNmUoILQXPrgY8qp9LU8
	 3HTBEAdpfLs0wsgMQoMhsoZKvoVjjz/2L+BypkSdCgARTDrlYy7TqGTT4rSIC6rlAEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fzoPtncN3Ixv6+DozfDioXIL+XPsvquXbVre0hBFnCI=;
	b=UQfglnH5cw/4JmILgDKDsth1aR8l1GKvdimGIp/vfKYQQpsAnJlnlaPyRcN9xwErsjou
	 nnxPP2mMrLhAhTXsbOPshV8rlqvgQjX+MCScfNKOKwHDh6AixtBVCwcUIGTmZYcygcuEY
	 DiOexbvBKY59tDplLh8ir4q8clUy4RLVAB7el3te2g03MinaUh9bDlKjCAlJ1JRlO2mLr
	 P3s8rqgo/4u+umeQkSfx+PHjI0X+jhIOIIu2yw8fttTFU+Zxdmn0fbkSWfPf6bC8No7ul
	 Gd48ClwoDNwoRohENr2slidq9cInUb5HuqPu8ljhDDutLNNujv38X/GKDysJK0n7DJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=d923hbtM;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BDB606A33A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 17:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4BDB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=d923hbtM
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5365d725440so105339501cf.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 09:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796147035; x=1796751835; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fzoPtncN3Ixv6+DozfDioXIL+XPsvquXbVre0hBFnCI=;
        b=d923hbtMcu8bEhIq/0uPi2sjjLyARKOa8fFPq8XEnDhvKuRxdoV0Sipvd7KjPIv+zQ
         0SM/+44zeBFv7E3ULO+NA3Jx1ZCJlmZGalWe2RnKwbbz3wVYeCkCWXtSSBzqNWCxgiV0
         o/JAfsiHP6pcMcLKzR5/EEnDrGGnfcwOzlfmQkwSHNSngWluNNkB7a+3DdmtFDXLw1Kk
         klZl7DMC8z+aIuAoIq3fMEWFK+/9xtm5qPdoyN+aTqFTGJed55xk4w62iGeTtf1MsQTY
         51jFOdHjWows9dwyiLLztvzQdYhC3bTWhIMojcGREcktGyJKaN7i3cy/YliwrH6aBp7H
         +Wag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147035; x=1796751835;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzoPtncN3Ixv6+DozfDioXIL+XPsvquXbVre0hBFnCI=;
        b=aUYuFTAGtfSNGbmhXrIJdb93/CHX8tpK1DdcXVpNupEmbpJIQHV6a8nDr9RY7W8w80
         Ts30Vr+mCKeBXYPva6fRaZxNYWEBPJcgKcT00zv0guYsagGwABohTDZ6CI30E3cX65Jv
         n9sEeQx+IKDY1wAXCQzQbUZ1umvoeyo6fhKGnPZhBV6giODaIogp2FqiWuJMKRDQ9EYE
         xir1k35QHgLH18wn5r1B2uatgoo69Yc04hXLKSpzXZtQgXXfKynvyiPQ3iUC4i6S/lwL
         DM5jA0vFt5BKPK3r4/FuBt7KCWJ+Wkbo0/+ZLNdFsuwwyyJjcaypPorZ+KQXM+h2OG3h
         IDUg==
X-Forwarded-Encrypted: i=1; AL+hErEgrpL10QU/QsKbYBJeDlgvFfQQwUi18XDonkTvICetqKMQ5TDrjSHARQPy0SgH1/0YxF59XK+m/193ivDQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+7HVfLGjaw5P/sVnMrqha5WAcSDivgFlfGhVQ2b87lNbnBtz8U
	oGdvAIaIqZPq+ny+3DHuuTJ/YBsvtPBGiBvMKOG3tp6tORMyPCWywKF6cNK5cHD48Y4=
X-Gm-Gg: AZFdTZcYO9uyj+sQ8CTV12XzGbR4mLfGOwzI/FhBAVTHa5EoYTNBo53OqLZZSFijoY8
	eQ0WaYYubaDQPAEPAO5Cw0BTlltlX17RvZVsLKs1FzYFcSJkYV3DOt4XJRW1GpK6EWLqAVzEBK2
	Izaywjlc1/3RUJesnnOHTHqDfuC8hLLQaxK1X84z6yEEuchjkC6kukcc3TtkSpZYnKcZB2iRMI5
	wnGLpTU6opKiP0c1uoUUDxbryAGVnFJKWiIX+4y2u0pihF+m81G1o6sZRGl6PJf9d1Afc5E2LkY
	MfdKf8N0d+QHVqfrEE5g8onKK/4N3x1x0vtlVz+whGXwNEOlri7q4yXfxxu5PZh+YeuUToA6y6Z
	ob26iqYsGkVleujfVfShLHuN38FsFVfvBxcaKHyHg9ZawS/ivnVpWcKweSFaXpWPJwCVGFd8Twq
	nST/4W43sSvy6Lu6as2pSL5N2non12z7wgEPtGyE4A4HT4DO5EfUfxvduhhZVpcadqtt++gpn96
	VEXE9SxhO2lZJOgAwhq+DjEzQYA5VTgx6+vzH/HzGU+GsRDz/gC3OoyOjWRA2LnJp4BAkfxnl1W
	zlbQfe5uso6dIsfO6CYAduTSzPj9z5riraVayA3z/wG81OpEiguaXUVSsCMkUnjimRVElwwO921
	5Kz0QMjKPLDPQGgJJ0w==
X-Received: by 2002:a05:620a:6011:b0:93c:c1e8:6504 with SMTP id af79cd13be357-949ba9555e2mr6314037685a.23.1796147034634;
        Tue, 01 Dec 2026 09:43:54 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a017cfb46sm1840863585a.28.2026.12.01.09.43.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:43:54 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: djbw@kernel.org,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>
Subject: [PATCH 0/2] fsdax: handle short dax_direct_access() ranges
Date: Tue,  1 Dec 2026 17:43:22 +0000
Message-ID: <20261201174324.5991-1-amit@modal.com>
X-Mailer: git-send-email 2.56.0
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

dax_direct_access() can map fewer pages than asked for. Earlier changes
caused fsdax's copy-on-write, unshare, and dedupe paths to skip a check
of the returned length, which can result in reads and writes outside
the mapped range.

For example, dm-stripe ends each range at a chunk boundary, so
dax_direct_access() returns a shorter length than requested. On a
filesystem with both DAX and reflinks (e.g. XFS) mounted on the striped
device, fsdax doesn't respect the size of the mapped range, and can
read/write outside of it.

The first patch minimally fixes this and explicitly returns an error.
The second patch makes the above scenario work properly across such
short device boundaries.

Tested against v7.4-rc5 in a VM with two pmem devices, beneath a
dm-stripe target with 64 KiB chunks, XFS with reflink=1 and dax=always:

- unpatched: funshare of a reflinked file corrupts it, and a dedupe of
  two identical files reports them as different.
- patch 1: funshare fails with EINVAL without corrupting the file.
- patches 1-2: funshare succeeds and dedupe returns a valid result.

Reproducer (needs a 1 GiB pmem device, e.g. memmap=1G!4G):

  dmsetup create stripe \
    --table "0 2097152 striped 2 128 /dev/pmem0 0 /dev/pmem0 1048576"
  mkfs.xfs -f -m reflink=1 /dev/mapper/stripe
  mount -o dax=always /dev/mapper/stripe /mnt
  head -c 1M /dev/urandom > /mnt/a
  cp --reflink=always /mnt/a /mnt/b
  xfs_io -c "funshare 0 1m" /mnt/b
  cmp /mnt/a /mnt/b

Creates a dm-stripe across two chunks of a pmem device. Unpatched, cmp
reports differences. With patch 1, funshare fails with EINVAL, and
with both patches cmp shows the files are identical.

The patch was reproduced and fixed with the help of an AI coding
assistant (Claude Opus 5.5).

Amit Prasad (2):
  fsdax: check the mapped length for all dax_iomap_direct_access()
    callers
  fsdax: iterate over short dax_direct_access() ranges

 fs/dax.c | 118 +++++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 85 insertions(+), 33 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

