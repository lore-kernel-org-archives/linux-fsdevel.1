Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576343;
	b=IxSFDcjXBw5NwXwkbHnL0Bt+SntTfzmwscyj9jIRuHmVgLMC94WQCdB+52J083H2nnYh
	 n7FRO2cO5fy1w6+spguhlWIK58/27KojEFrhBo2MSbYTEm2AJXNNMc0xkLuevRQQz8sWr
	 UyBcYrkQm6TYeFZc9i5HPx7H+Llf5bu/9uBzpltGRxMIPVZ1O0z5ioMpSK6BdCHgrtzag
	 BEmaIBkYdQ1jU9W+O6EvaBJFN1edQsOOY0OQlPL6Ladn1D5+nEFL+ocB4aBd5AXJTfiYH
	 CFdRdp29ZCRU1YaxUHFvoCO8qDCQEQZTht0cG2KKIw1BrrUrLVMbCXF/WjAWAWb+1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576343;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=VW5Rs5f5tLaph0Jfprf+ZBrMGB3fProWpHxONAm553k=;
	b=qwrtao+o1OYWu1gE6K65dUP9DEQhgMNVwfpEysvooycqGCIc//65rE/aGa2WtYMDKLmD
	 3LDsjLl1nXv4C44hDzbSreAdRc0l30Ugc1qVIfG2AcA7MZQInfjd1tFZDuXhEtm8XIsfQ
	 XoKVP/3Zemp+9HGnqGFyBiQDFriThDuk1iEhnqFB8HJqzrYLXG9DcuoGGE1kFTnh5FkBH
	 bu8z7+gIeFlcLeDWtK/B5IBI2t1wZsDKJdpz0fVAwSqZwrf3p+FHurQuuyvZ+rL5n/sjN
	 bQYQPydytYZq6KNHeXaiYqegO99AAylLNo2DLPYhr28XXSdfZiLDuOBP3O+cKK7csyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=WgXibGTL;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=MMQ7usDP;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF55606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 06:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF55606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=WgXibGTL;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=MMQ7usDP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797576333;
	bh=HowdHInhF84MGeEvIB9cyvawOlIBC9Y5R2hRo6k9IbQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=WgXibGTLmkzFGmRGQl9BNFfmMecQiwMVBYXrA9GgeMoAI9oJnje9xRVy1IrLDvpaz
	 YJYWkhHII+V+3Va5dSgsqSfiey1z0+zXyr2HyBDitcjI7KiSd3D5AEDRKMZGzpV2El
	 5g00SAAAjLbzc4xHapWyI/4yIEK1SPW1eEscv+T30KwXKcQxMUWvi7H0KWBZ3rAkGz
	 gKB5CvabSFycbBRZ4SRFyMTP/X1KjBDRe/cXs9EHwJ031gXt/tMXpaQ8VvF+w7ao9T
	 4mZf169/0ZsHZP4FM3xkHpwAe42Nio+ZwaauI5OknZtd+n6GQQ6qFVOAeeoj5OhDhD
	 hRdhtsTZ6nvZg==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id TDLE1tjERfy3g+cDPcx1ZQ
  for <linux-fsdevel@vger.kernel.org>;
  Fri, 18 Dec 2026 06:45:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797576333; bh=HowdHInhF84MGeEvIB9cyvawOlIBC9Y5R2hRo6k9IbQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=MMQ7usDPhLamOXwYfs3ZTtMrT5XWXJkw4vHkgvISE6VYqvFcBpbQuuaOtACybbptB
	 ot0Pz4Wrovgo08m4nQAqWe/e55180i3ep7fAU4hRKOB5A0xBDTcFWjhU7v7kPR+9Wy
	 oB8rmq1bo+cRWc1iZpHQFeSBms1M6dLR0zOwbSxBs6UrPmXpQjuwO3rJqITC93edbB
	 UWuVrgb8bo+5FYINtfnx52ALPzC6VsiP23X/Iv+ZvDSd09r48aEcYHAPdbTYPrKbLn
	 +QJSRLmXIQohwUGZfciJFcQW1eeBU7joFMueJjgcvsjdtHsiPsTPUZIznfDg+5VVoz
	 UKD5USxvOdkHw==
X-Session-ID: eCMpSDH0TQO9nN6pkELNog
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IqndFxblFqJZ+HmqKqvq+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id eCMpSDH0TQO9nN6pkELNog
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 18 Dec 2026 06:45:33 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Yangtao Li <frank.li@vivo.com>, Sergei Antonov <saproj@gmail.com>,
 Hin-Tak Leung <htl10@users.sourceforge.net>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] hfs/hfsplus: update the index key after inserting the
 smallest key
Date: Thu, 17 Dec 2026 09:24:57 +0900
In-Reply-To: <c031d8db2888a85b08e6f386c4d2f86aa63d882f.camel@dubeyko.com>
References: <cover.1797302738.git.kyuwon.cho@skku.edu>
 <c031d8db2888a85b08e6f386c4d2f86aa63d882f.camel@dubeyko.com>
Message-ID: <179746709772.4070357.12365738004690428673@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Slava,

On Wed, 2026-12-16 at 15:48 -0800, Viacheslav Dubeyko wrote:
> Could you please explain for every patch the simple use-case
> (reproduction path) that can show what is going wrong? I am trying to
> follow to the long explanation but I still don't see the issue. If you
> can simply explain how the issue can be reproduced by a simple command
> sequence, then it will be much more clear.

The sequences below need only coreutils, hfsprogs (mkfs.hfsplus,
fsck.hfsplus) and, for the xattr case, attr. Run them as root in an
empty directory. The volumes come from mkfs and see only ordinary
writes; nothing is crafted.

Patch 1 (hfsplus)

Files B and C get 600 extents each, so the extents overflow tree has an
index node above several leaves. After a remount, file A, created first
and so with the smallest CNID, gets its first overflow extent record.
That key sorts before every key in the tree, so it goes to the start of
the first leaf, but the index key above that leaf is not updated, and
later lookups of the record fail. The remount matters: the driver knows
the parent of a leaf only after a lookup has gone through that leaf,
and right after mount none has.

  ap() { dd if=/dev/zero of=/mnt/hfs/$1 bs=64k count=1 oflag=append conv=notrunc status=none; }
  truncate -s 256M hfsplus.img
  mkfs.hfsplus hfsplus.img    # its data clump size is 64k
  mkdir -p /mnt/hfs
  mount -t hfsplus -o loop hfsplus.img /mnt/hfs
  touch /mnt/hfs/A
  for i in $(seq 600); do ap B; ap C; done
  umount /mnt/hfs
  fsck.hfsplus -n -f hfsplus.img
  mount -t hfsplus -o loop hfsplus.img /mnt/hfs
  for i in $(seq 10); do ap A || echo "append $i to A failed"; ap C; done
  umount /mnt/hfs
  fsck.hfsplus -n -f hfsplus.img
  mount -t hfsplus -o loop hfsplus.img /mnt/hfs
  cat /mnt/hfs/A > /dev/null
  umount /mnt/hfs

The first fsck reports "The volume untitled appears to be OK". Appends
1-8 to A fit in its catalog record, append 9 adds the first overflow
record, and append 10 has to find it. Without the patch:

  dd: error writing '/mnt/hfs/A': No such file or directory
  append 10 to A failed
  ...
  ** Checking extents overflow file.
     Invalid index key
  (3, 1)
  ** The volume untitled was found corrupt and needs to be repaired.
  cat: /mnt/hfs/A: Input/output error

With the patch, all ten appends succeed, the second fsck reports the
volume OK, and cat reads A.

The attributes tree has the same problem. Here B gets 1000 xattrs, and
after a remount A gets its first ones:

  truncate -s 256M xattr.img
  mkfs.hfsplus xattr.img
  mkdir -p /mnt/hfs
  mount -t hfsplus -o loop xattr.img /mnt/hfs
  touch /mnt/hfs/A /mnt/hfs/B
  for i in $(seq 1000); do setfattr -n user.b$i -v $i /mnt/hfs/B; done
  umount /mnt/hfs
  mount -t hfsplus -o loop xattr.img /mnt/hfs
  for i in 1 2 3 4; do setfattr -n user.a$i -v $i /mnt/hfs/A; done
  getfattr -d /mnt/hfs/A
  umount /mnt/hfs
  fsck.hfsplus -n -f xattr.img

Without the patch, every setfattr returns 0 but getfattr prints
nothing, and fsck reports:

  ** Checking extended attributes file.
     Keys out of order
  (8, 1)

With the patch, getfattr lists user.a1 to user.a4 and fsck reports the
volume OK.

Patch 2 (hfs)

The same extents case on HFS. mkfs.hfsplus -h makes an HFS volume; on
64M its data clump size is 6k. An HFS catalog record holds 3 extents,
so append 4 adds A's first overflow record and appends 5 and 6 fail.

  ap() { dd if=/dev/zero of=/mnt/hfs/$1 bs=6k count=1 oflag=append conv=notrunc status=none; }
  truncate -s 64M hfs.img
  mkfs.hfsplus -h hfs.img
  mkdir -p /mnt/hfs
  mount -t hfs -o loop hfs.img /mnt/hfs
  touch /mnt/hfs/A
  for i in $(seq 200); do ap B; ap C; done
  umount /mnt/hfs
  fsck.hfsplus -n -f hfs.img
  mount -t hfs -o loop hfs.img /mnt/hfs
  for i in $(seq 6); do ap A || echo "append $i to A failed"; ap C; done
  umount /mnt/hfs
  fsck.hfsplus -n -f hfs.img
  mount -t hfs -o loop hfs.img /mnt/hfs
  cat /mnt/hfs/A > /dev/null
  umount /mnt/hfs

The first fsck reports the volume OK. Without the patch:

  dd: error writing '/mnt/hfs/A': No such file or directory
  append 5 to A failed
  dd: error writing '/mnt/hfs/A': No such file or directory
  append 6 to A failed
  ...
  ** Checking extents overflow file.
     Invalid index key
  (3, 1)
  ** The volume untitled was found corrupt and needs to be repaired.
  cat: /mnt/hfs/A: Input/output error

With the patch, all six appends succeed, fsck reports the volume OK,
and cat reads A.

I ran these on the hfs for-next base of the series (6ff40fdfc7e4) and on
mainline (741be8d29b7e) with the outputs above, and on for-next with
the series applied, where all three are clean.

Kyuwon
