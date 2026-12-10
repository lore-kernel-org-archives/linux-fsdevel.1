Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873661;
	b=b/rbWuMtFqi8TKLNzWAREH68au9huQCdxWF56yeROjS6SlvfYFlbstYhpSeO7ucJz42q
	 sBnAv4dh4buCuPoxNi+gSu9lFSN7/mlUvXs1UlR894KvKsKllT8EwcFNA5WoaSyoauNgx
	 cNCVucA1y8Kt/JtY5A67XQB2QyQYF+4QUhcNjHTTsxWEr0bVO8AM4axOvP+Q1fwK1bPyT
	 r3HNMI9GfXoJWt10zgw0jRA+xiU1oF1wosTHz42jPUSgSPjJ5gDiGEu0me+bGCBWvYq3t
	 d9T5UapdeUnUomyMrL21GHOAapH7DtaCQBq7lH6Seq5VsB9V2s1Rg2eYJsQr7D4rMCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
	b=UpX4rXUpY86ASIY3ZTXknG9fgLVfkhjogXJTl4ARlwUs9W3ngEvaUqnLTGLVo6EKyBGR
	 CmWBfl1f7pIp5OLEDdzSdkwddw/HsEChC8tNyXJyIGox9YZlqPJP91voO1DCShDxS2M7O
	 Tq23L1uOgAsQMhmxv8oRimOS1HV5J/TnWPS/fnUqzrFrCj3/I4Cx4P5ZhNENdgcHEHbc3
	 daT+3pdMzn7sdZ5brgLvPMyL6hR0P8LomX8E/Cj3aUEm1gjJHO7uR3MHumkAkA0AjP9VV
	 sRkMhVrashbil+Gwk/NhuAhkFgZVYm71VO0yoTTubHZeQIzEB03GLfJuOZ9LWm8fDZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUvLc1Dj;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AB1606A323
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 03:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AB1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SUvLc1Dj
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2efddf749e5so2121645ad.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 19:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873660; x=1797478460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
        b=SUvLc1DjBLi1HtYi++LOCDGq5vbhFMe+naCkOO2bPFSd7dd2ybUiFS+DClwgfTzR/H
         osb9wVwhSUaTp6s3RBJfo9oU9CkXvy7X4IvP1svYpS8ZYSG13/8msSbAbrJWWHxWgoJs
         RMpkFxv+I6gp8Jp/G4jr5kTEF2d6Y8tYnml88dCT7Y0m20+zib+F+M5yFqhGxRtkN+9B
         PYdvaQIcEFqco79Jzl4pcFCCxAVpiOyjYkulsvzpUsOIchbKAL2gENZd+ecPDlhiV1U+
         1F9XINuztyJ0yeqJJUQz2/ZFN2EA237906a+Z6AfCkzhODzPraA/wnc+GziCAeokpGQN
         9afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873660; x=1797478460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hybXMa1WlNjBVDmGnV0kGdda+Aoeg61K0aijBSeJK0M=;
        b=yyxd1xviuJ8VeyKhp8Eo7tkS0IfVzjDM0xvwHJCK+PYpKuC+NcTmZOJFslOih7NMox
         FqiTq7UCpXEIjVc0G1YtOUQJta01qknG0OojvG3QIduvGKKU3LfKAIjLrQnMBuwuU+gl
         CVlB7HkWdhMnbHK+AQyD+26hTWlJGhlDOwlN1dNDftuToBwuAb6bBRq4WlGSAyUwQPi/
         Ikvn+0VGq4jFCodoHRH++DgAspHSMRp5GANp/tDPbo2a7pcIXWpktJXBZ6BtpM13i0ix
         xanUB4xxwWH3ToXtLZh80nIe5SMuDe5HNM0a/IQvNaEZ86MX2hJsAsKg4NErnuffwcgV
         Me4w==
X-Forwarded-Encrypted: i=1; AL+hErG2+uVqBTOwc6Bt7s3fRgeCv8KgGAMkBZ0fZ/bhUXqJTvWmY9eGhOsNAktvE/i5AFOmriOVIyDF2JU+ox5i@vger.kernel.org
X-Gm-Message-State: AB4q+uEViRZ4z0G5HRMR0G585f7rkBSViazIY1Jj3E01/H3YLeevdfqD
	r83wECdI6Iw5cRZzWnmcP9fUIOd8zb8wYtvq3zR4XYUXNgFyLXgqAWvjRQTS5h0w
X-Gm-Gg: AZFdTZdtXMtw0bhDrpFxQFdL82UDgbuvfs5SPqhZxlXlfp4u+3a0ucZwlCfleQ2aSb3
	DV55RrBOIkfWoJYMJnyehgHMfpb2RH7S1MaFIFnsMXl6waz3LnrrkYAtzCDPyP5kc2Semp/Zexo
	a4VpfQko1kkLF2Vi4+Iw0onvyUqCqfifY+aNR95uhkNf8eBCjYpFQWs7d5jExMvGPCHYdlKsUgR
	lSF0NeTajeZbICjBA3fwugKdm169ZMf5BTE/rcoMbfyf7UUPlxmVzOdEiED4d0v+YMh+5VO51J1
	M22m/QTpA2LJ8DkiPI70FI4S7ogbOIoYErwiHUfRCmlqZatKC/xRqqotMdN2Uu5jXVs0MmjxQy0
	h5qPreKDBa4ZO+aV66vY7PMfhmPTl+rrif1aEU7WV/Vli4bXXosfYJl13xEndqB+ZdpuePfuOOd
	+Qn6O4sVldOqxYfQooe0rJ16XEychkDyjJgyDVcZPXueWznG2MEQcNYYvFNdK9E/nuNwiKAPF/N
	oweONHcJqzZUGwrMajwdAV3GxE/jIV5yGOU4PDBs/qufap7Uxs6p5/y1VBuZegZtehs6Jf2AnfH
	Kq2Ai2/J4iui5UXDi3MHBCozSVAtH+WnZvMXM6LzfMqzmRl4tOBKYRPAeZSkhGA0thk7cQ==
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr9808395ad.42.1796873660071;
        Wed, 09 Dec 2026 19:34:20 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3347a3sm28479055ad.1.2026.12.09.19.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:34:19 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: david@exe.dev,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	fuse-devel@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] fuse: fix data loss when writeback races a write-through extending write
Date: Thu, 10 Dec 2026 11:33:39 +0800
Message-ID: <20261210033339.501928-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
References: <20261127-b4-fuse-wt-eof-v1-0-e055e2af652d@exe.dev> <CAJfpeguFtWEh0U-f7OOxR=v7bWCx50-Hsgqujn-KyTVrMKoL7g@mail.gmail.com>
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

The deadlock sashiko describes is real: I can reproduce it on v1, on
x86_64 and on ARM32, but not with the selftest. Its server does not
answer FUSE_INIT with FUSE_BIG_WRITES, so fuse_fill_write_pages() never
builds a multi-folio write.

The reproducer is the selftest's own server with FUSE_BIG_WRITES added
to its INIT reply, nothing else changed (no delays). The file is 5120
bytes (4 KiB pages, so EOF inside page 1). One thread loops: store to
both pages through a shared mmap, then
sync_file_range(fd, 0, 8192, SYNC_FILE_RANGE_WRITE). The other loops:
store to both pages, pwrite() of 5120 bytes at offset 100 (page 0 to
past EOF, still inside page 1), ftruncate() back to 5120. In QEMU (TCG,
2 CPUs) v1 hangs: on x86_64 (q35) none of 5 runs of 15 s finished, on
ARM32 (ast2600-evb, Cortex-A7) the one run I made hung. The stuck tasks,
from sysrq-w on a later x86_64 run and the hung task detector on ARM32,
are the two in the report:

  pwrite:          folio_wait_writeback <- fuse_perform_write
  sync_file_range: folio_wait_bit_common <- writeback_iter <-
                   iomap_writepages <- fuse_writepages

On v7.4-rc6 without the patches, the same test ran 5 of 5 runs to the
end on both architectures (about 11,000 writes per run on x86_64).

For the data loss itself, passes out of 50 runs of
write_extend_eof_test per kernel:

                                  x86_64          ARM32
                                  base   v1       base   v1
  extend_beside_writeback         0      50       0      50
  each of the five older cases    50     50       50     50

So it reproduces on ARM32 as well, and v1 fixes it there. I can send
the deadlock test as a selftest case if it is useful for v2.

-- 
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
