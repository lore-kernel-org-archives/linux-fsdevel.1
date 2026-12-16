Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418491;
	b=arMka9somhz1xUVpDYrXukrBAwDR2eInSxtwS+jSviumOIwDqyzhuS2qkAUhYwSv7lPO
	 7uje5EBTFo7o7YmypS1Yq7TcUTBaCItd2Lxr+3NRje2GhIC60EXhOJUq0BbsffnrA6x/v
	 FJuWVw+d3r0w1F452hER50v50t1lMVw6oI7bIDiC85iHCWD97BrPwrSe/FO0v8R9EsVVd
	 ff2FjrECWwOxrZQr2hQY9F1G7dln4pIowaIEFj+NWbNvxPfcRicymbs8Gelw20EShnFeS
	 y38FNkyfNLy0bzKBMYByHomzva9EZo8enyJhM7Q8K6P+3gzsd2RHNIO2Fjwj1XepURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
	b=5VMYWO/3jb0zg2KIc4z9kwMmdrclSN8PL2DHntivqbhcj8/KPhUs00cI72Th1DlMaB9B
	 3nl7btUoht8gWt0jbrNv4RiUdXzTMGRAV+0rQUj5eeFkhlTsB4NBZj/7OvqBqT4eY6XMH
	 Yu8sKRHaaTuNgIoSoP+z4wNygxCzBuKS4zeyOaoXGFWH7Zsr29K3d3QYVlsnAZzhgpWrI
	 Bz77ARbxuaSGFixvQb6xlyVwV5GtbIv8+JK27Bft5x5m63MJQ1ceyNsx5CLuCsPisax8U
	 jmGLMZYChbtUuXhG5DxfAC2iF2EfxWq9Uk3O9Q3YG845edy56b5eF7UAmSoRG8ckxYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bpTwM6YM;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B496606A689
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 10:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B496606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bpTwM6YM
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so822680b3a.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 02:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418486; x=1798023286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
        b=bpTwM6YMziUd0eT1j4Z1/gpi39UwINl944ADAU1+7vmtXVRR24q27L61PWAbi1Tifk
         16vOWKYyqmEfcjRsj7fnU7ure7PjVjZ4XHew2b/m5yJJskvyIAVXtRZE2k7Bzd+KWtj7
         yGXcMD+/r/h8PvIYy3htbUEbSe7xX7eWFhcCn66z5ZRl5+6VUPosgVNEE6SI5TTrtvYp
         FAT31rFLFgIe6gYYiwpWL2DAFzv9egZmRrMJ4XZgh9qIFl6JiAhmi1WTfqnOcmfRZYNf
         uR4SfOPvsyFNzECMAFzGvk7h0dvTaPG5yX2h1xTA8O7xrOqd43EY6DxFlIDNZ4cjOkC0
         wh+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418486; x=1798023286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
        b=wGRQoPVUR8vZDwUS5B1SQD1FKmF64/iTRIsSF01dS/4hjBotDTnrEoSi3jyYR0yV6N
         baQav18lcdYTC/RHSACILERf0SeMBTq1CSpWQBSnfg+gPO6PFXo7F+/3KTBwzhoXoqV5
         Gg0Ml+Effxc78hxUQ1Vvt4UtOCkQ5C2EW+2TDVnht5dvPY/fc5Vxk5t9xomxZVXBYBnv
         sw56NxKKWNh0z9PPDJcqVWp3DRIm3psMXzjzyzVDN05Hhrh+LBSw2n4C/2nHt1GAySy6
         7IQGXEkT3/kiURVzZgRWpPh2bav+s8B7DgcKdYg0ts9emuSrJf//OZTKDJEy4yDgJvhL
         5vpw==
X-Forwarded-Encrypted: i=1; AL+hErERdHanQcrrVFzwLv5CnJlw0m5VYBvsv/B75XNdc+rrS+KQSVlFys+ZzKT/3Go2zWQVKgdOOwF+GuO6K24w@vger.kernel.org
X-Gm-Message-State: AB4q+uHnmKB7PgaXI/7EnpxhLx0Edph8kF8Co8r1cyhlT0MIkmrFKjpu
	H7+lD2PicvFHo9k+YPPEjSlAmKq7hYEN9z4XXonRZ/A3OHErqwNLrsv1LWQJ5fUvas8=
X-Gm-Gg: AZFdTZcC9mIS5AxAXtbiwbhQYUCIgZgMOWs+FnJQBZKuQqjKyq5g55ICzNtaA8ioU/F
	hoxAN6dOFM2p+CFEH69e2OcAF7qU83roG/pnIYGTaeaxzDpx3Q7AKqWTkGvRiPjQswQ2jF2FMRI
	iWwWkN0/I9XdE9XfGBo+V3iZ9memGJdyxybGq/PLa16Cd7RIAGl23v0sLcLpSJ11AmXD60zjX3b
	JmtJKYxQ9okuftDCoabCOBwbVkaehH2LWUhlADXN4egK6ybVRtJw6kZmirJjrPxnD/sCDsrZ0Er
	tyBwedqiW4JOdjtUqh37rsfytFf8Y5X5UQ3uBSpei3OQMwVQDBU7QRqRUBA0TsL6ZaMs8TWYFud
	GINa5an67nFOXrv/KR/wYJB1FAYtll5NMoToDNG24jwUIAU0i6XfLPL9VfrF6HzbFngsXYKHMsW
	wplqNxo9lvSWEUBzp8VbmkGUD8HW7tWnRli71tlQq2SRatfSpZOY8Epl94eSiJyRVuxIIeeIrhc
	FlUjLtRQ7idWFqGZQCCUX9GQScr1sz6MQe7m3/c1PCoyFzr3uWawsAWoYNzUystlXiAzMdrLFlR
	8cvhnkWSiEntt5FgQWsnZd5jFkiUKNM64OeCIaa/00TG+Ad1T94KJFhWAe6NUjfZKWX7dAs7iuH
	FQd5hkr5DrBm4GCA=
X-Received: by 2002:a05:6a00:4506:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8f0a3906493mr1481973b3a.38.1797418486021;
        Wed, 16 Dec 2026 02:54:46 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:54:45 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	David Howells <dhowells@redhat.com>
Subject: [PATCH 0/2] add a test for statx() STATX_PROJID
Date: Wed, 16 Dec 2026 03:52:35 -0700
Message-ID: <20261216105434.1376465-1-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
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

Add a test for the new STATX_PROJID statx() mask bit and the
STATX_ATTR_PROJINHERIT attribute, posted to linux-fsdevel as
"[PATCH 0/5] statx: add STATX_PROJID to return project ID".

The first patch teaches src/stat_test to check stx_projid and the
projinherit attribute.  The second adds generic/812, which sets project
IDs and PROJINHERIT with xfs_io, and checks that statx() reports them,
that new files and directories inherit them, that 32-bit IDs work, and
that the values match FS_IOC_FSGETXATTR before and after a remount.

The test is skipped when the kernel or filesystem does not return
STATX_PROJID.  With the kernel series it passes on ext4, xfs and f2fs;
it fails on all three with a kernel that does not copy stx_projid out,
and is skipped on v6.18.  generic/423, which also uses stat_test,
still passes.


Andreas Dilger (2):
  src/stat_test: check stx_projid and STATX_ATTR_PROJINHERIT
  generic: test statx() project ID reporting

 src/stat_test.c       |  12 +++++
 src/statx.h           |   6 ++-
 tests/generic/812     | 104 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/812.out |   2 +
 4 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100755 tests/generic/812
 create mode 100644 tests/generic/812.out


base-commit: 71641219a506ac62bfa231592394265ca812670e
-- 
2.43.0

