Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264556;
	b=ziUlaQCOcFvd6HtRgP0m2Pld11Awgg4gla9XWIkvRLSYBzHpgaMGZrX0BgYrtWCIgIEF
	 1dl8tnVmlUNzME5Vn4+tgjtF5ZfUvg6Ag8d/GDe+/kXCxOs9n6xH5WaVQdTHbtR6pWNAu
	 cMsYXFysg8pZPJVPuG/nI0zrwxVxY9pMOKaNR1hY9rIGtDnyuRhADkBvUq0RxlJ7td8j6
	 nFF6xZGKZu0CQ2Yaojq5l7HMIeEs8n+EqNx64APFSNEnabOOVJromh3E1C5WQWcS+UDPh
	 34bSWlf5YnAJ5ueykOeCvM9JTcK9ViWJgG1ALVmedqzOcktBfcFH/LWj7E03zglCLnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/5BhMRBmmFB4p4FjF1KGx0xemQuK/p9Qc5EjpCxMv58=;
	b=diVjybMQgYk7Yor9ZE+tscoeGwYWsvC/NnxbGZLGO2XfkbOw8LC5KcaKyh1Rxy87Pcgv
	 3LY/Cw44Kf2gnMlLvdOIj7lf7P5M15YfNLOHdPfqyu9iVUHi9C1ujxWA++zY9bRXV+q4E
	 TaPQ1C50UXuu8Hlo1g9PqT9GajDOzyYZJqUW8oS3TSUtESlA7opaN0v4CFK2PWdj7pN6r
	 dbS5o+RGLynMu/U6rs+UbEBo/EFLW0TNY1pUI5cQ5IY59+sMQ0vxqar7refeBe1CwPIzT
	 wIIjsmBSIDsfJ5QvEjn5W4scpHU0/f7U0zIM9STIa6SA7QDhw9+BiIwkTW6dqxl02Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=GxSTkgVR;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DA0606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 02:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=GxSTkgVR
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5361e313e63so185261691cf.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 18:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796264555; x=1796869355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/5BhMRBmmFB4p4FjF1KGx0xemQuK/p9Qc5EjpCxMv58=;
        b=GxSTkgVRR2LZX8AK+Q98jBCvV4BYKqToTcQc7vwcsVHozzWUUPRo9YDRN0lK99yjGL
         owGaDsgXupvjPrl9LRMZ6jkqa4nrrEdr1XUdbwP8y0UOTmpvVoHIf98xbas9z/8sto+z
         bNR+ybyiPBW1y2veOlBcSOaob3AHG7exVYs+V8vOGIPSNrp0H3reET9PoND7HX4KVg3E
         UMdXTE+tpiUB41Qwe+QIVVtn1sflpkLct1SBMr6NEBDEAv+4PVpwF4Fn6SMGUspLYLQi
         kwBjQ6xumLT7SoQ/bLlzqZIOFZSSHK+3E9P6VD033+YJt1E5Dcobx22lpOvvr4MgVW1p
         UvHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264555; x=1796869355;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5BhMRBmmFB4p4FjF1KGx0xemQuK/p9Qc5EjpCxMv58=;
        b=W8owRcDTSbQS3Ebf/zyfWdM5YkfPacFhlQM9bCheSeFotwuGkaWTkPAlgTPaWyw6+y
         YACO2GJX7yzA04TtkjdIczZ3ppynj5JLmRpv6u9brnhj69/RISe4qv5zkz1L0xgltkAO
         gwiSFU54lxOegzKsnUkCTIAFqShw1frGJZBi1n0Tliw3mTI+YeGxic+sKpEtOGFkBbW0
         QuUqVQ+MyDc48Wqol1EXwmkU8MJ5qN9+LNOI6+PAHXuspFtJx5cTtBHgA8HtY7JXZ9Nt
         SunsKSzS6/JBeSe5fG0ZhHsD3QDtrsZW4DJJaBvh5cj660ZJBGE1qLzxdo+goyBy4MDj
         lM4g==
X-Forwarded-Encrypted: i=1; AL+hErF0/GbW+Ym+ip9GMReRHjPL3hUhJgmHC3uxCDdqloR2X/SlkRbOlBdHXohfMJUJDsMT3nGrDOPe2fSw2FlS@vger.kernel.org
X-Gm-Message-State: APuU4Z9kJP3dtelUhmMZqSgY4UksXRrP6YvnkydRX4dbZT8tQFPaEjWV
	jTm5PsuJjKLhcX6q5Tx3JeB8PUZzNDcfUFgkwt5WA0PnZzA/0jr29gHpZRznaue2Vdc=
X-Gm-Gg: AZFdTZcY1YslPtiXXaDNhEIsHn168d8yIHuy2WNV02Kj/G6hAPi/nMmUom2cunxkZgo
	yFLtEwMQNayYDnuZKLAgwjniskQzaVmPZ5sE66jc4TKPSScaUmuf7Pq6jyf86aCTmQMf0FhMAtA
	m9uB5hvILSzG6LK0Y/BDtjtR+mFNoD7weotcQfu4McwXwKrYTQXsBWC/0PA8ITqggDFC23z4yF8
	PSCEZfW+2uG5XUP3VWp9s/PJz++/uGcmcVWtqiojOTW4xUhls/mNGc+HittxOYSsIRTD12yPkcf
	hSnw8VBkoYHq1wJYR4VLAh/bZHA5RsOd2BK2vf0mCZN3X8gPujq3ZlpkPm89KNX29SqNRULfXxE
	6pAhWtPiP68W4cisnw6ctegnkAA7u0Cnb+HFTDc/5hV2IA4G/gy3TSKCGWlrHgZMuCOipXXLysy
	DBRNd3L6K/r2EJ5eeaSWVSs+IZtHyoLg2JbvdV/2zTj+6mQC3iUYBeKKWmsqh+eLeHgL1AxYQUw
	+XsNnOCArdnycRFUVQCChGL1JCto0QwCquiCSoeA+ehLwiTNW56DnFSRsmUGUfc0e6nbQat64Gt
	IRc3lUI8F2ZL/7Jim9e1DQ1I3zQn091NASGtuQbCbkWT4LMkSILH110F0wnrQA2bWeTPQ2vbnjL
	NS5nUKgxC6IpQ43BFvg==
X-Received: by 2002:ac8:598a:0:b0:533:3fc2:8b19 with SMTP id d75a77b69052e-55d769e1664mr810723281cf.20.1796264555174;
        Wed, 02 Dec 2026 18:22:35 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fd18b2asm211195766d6.21.2026.12.02.18.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:22:34 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: apopple@nvidia.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>
Subject: [PATCH v2 0/2] fsdax: handle short dax_direct_access() ranges
Date: Thu,  3 Dec 2026 02:21:37 +0000
Message-ID: <20261203022139.1022927-1-amit@modal.com>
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

The bug was reproduced and fixed with the help of an AI coding
assistant (Claude Opus 5.5).

Changes since v1:
- Patch 1: describe the new SIGBUS condition in the commit message.
- Patch 2: add Alistair's Acked-by.
- No code changes.

v1: https://lore.kernel.org/nvdimm/20261201174324.5991-1-amit@modal.com/

Amit Prasad (2):
  fsdax: check the mapped length for all dax_iomap_direct_access()
    callers
  fsdax: iterate over short dax_direct_access() ranges

 fs/dax.c | 118 +++++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 85 insertions(+), 33 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

