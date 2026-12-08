Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725212;
	b=4eicoyfBh28Ry7lnY4NYOWqgARRbEY6hzBERViflY9/t6itacV9QhyZBnlClmVItM6+B
	 BlehZlBIEymIOLaeuQMH22InT50xSrkpRsCqcwrNYJ0J/iD80USVcK0pU7L+48lglHyk7
	 tCj5/U2sbJzhnf78w5BczWnLwRRKyFd7SgzMbLkMv2OpiF2f7eQLY7n0aHhFJaDdVSnSb
	 ngvfqZrQE7rjs/qmRbiec08kSddlWrW6BaTGoX+5l5nA6sJ6+Mc1KUgjGUBPP9XrP6HSG
	 zIPPFaNoYBjrMEu8zlHHMNpg8TrbifHr+p9UVR6qeZRboFFFccYsIJXYCHXTcgY5IIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725212;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=loTutNyHeIyO9X7cnpdj9tFNy9zRvta1SJXCMVJ6kI0=;
	b=CqQDh5jVOSEg3UdnnVEWDrrJ8hchOBvePfF2R1bPoAbvfoRM6seoup6Y9c8E96efjBmo
	 tVXcYsuC6rTa/hYi25MW8Sj/50Onj1DwTNURmSD8/eM6H8z0JqxTtNJv7MhdxF3/G+ET1
	 hMVBjlUg7BssQSOeWPiMFn/F1FkEvwkQ5YaG/UR6xuWCm1VCEQNbWY+rbWSSSSZKfCUf+
	 BirShNepKRSBv7yzJ62sC8AjAnYzaPtY0n1/Kvx/b1ordhq9Lpc3bppWc3g/BNveIZqQ9
	 4LpSJNqHtsf03VjqMLOri+6E04p/sF5kZsiOBgCWZvoKPfb+jDKbbBM7k39JJaMwdJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tCKaRbds;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=A9KdXyth;
	arc=none smtp.remote-ip=125.209.209.19
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF95606A32D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 10:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF95606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tCKaRbds;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=A9KdXyth
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796725203;
	bh=QcihHClxUtZ7Fv38iGlDumyKxREAB5K/xKz9Q91gZYQ=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tCKaRbds4qM/YMsSwvrydi9LX7HP7WfQnDVPLfWOmXbjl+XRilXT8f05iOAUGZLss
	 frKAhQH+p3Q0KYGd7p9AJXnPdzx6aS2f/pAwb/nBcE5ww9ylMAFFYwiN4wwTsqlapE
	 zXJ+DsFptTV0xFXRrZ7UdGPrA8wBDAAT7fkyD4ws8SOQ4UpgjNIdEA2QHOYSM1wW49
	 R/hrxbkHZSjcC7EGzfAfpUzqYKMrX4mlxOBwe5BC1gSk39ruE5KuIlOIOktY5cBMk+
	 9c7fyWWdstOFeVV2EJlXhrwinypw871++5Za4AguS8PABD8/0zcGRRfcPZvYlRfMD+
	 gPz1yCNr2ArKQ==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id chMGuF9gTpKc5YflCFQH7Q
  for <linux-fsdevel@vger.kernel.org>;
  Tue, 08 Dec 2026 10:20:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796725203; bh=QcihHClxUtZ7Fv38iGlDumyKxREAB5K/xKz9Q91gZYQ=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=A9KdXyth8JS059Xb/cwK4jEnU7u4AzUeAjB+hW36lQlfyXhnuHsgYVqxPRQNnkLTx
	 ltEPIdplswq2Qixl2aJgsIeB32O0kuRjB38y1c+PhSDUTSqg6gIw90BAUiKerJtoZf
	 N8RxTczfBLXZ0Ouf5XQqe/DhTMxsp+IPW3AfLY3K+Ljl6cJw4qYSJtfaf2J8sC600R
	 PCPosMDTkY7sKr2sjcZDQO1rTQWqt8ALHOY632XS0taJ7NWAPV66IpI0uQAzUhHLhd
	 BU5sfDg4Ul2KQ1DavJgUV3z/8CChgHUjjrAZHNn0zkSNRs+3jh5JsTGok2QNKcnTtq
	 FRYeaSO7PgoCQ==
X-Session-ID: J8CUPoqeQsCJA-5jjWxviA
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: zZblFoMlFqJZ+HmqKA2Z+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id J8CUPoqeQsCJA-5jjWxviA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Tue, 08 Dec 2026 10:20:03 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Date: Tue, 08 Dec 2026 18:56:08 +0900
Subject:
 Re: [PATCH v3] hfsplus: validate attribute key name length on every read path
Message-ID: <179672376861.1719019.11774890849217871285@skku.edu>
In-Reply-To: <3dd1fbdbc94f4a1b41629565295ceec68e616186.camel@dubeyko.com>
References: <179653694340.214440.16243261264542319861@skku.edu>
 <3dd1fbdbc94f4a1b41629565295ceec68e616186.camel@dubeyko.com>
Content-Type: text/plain; charset="utf-8"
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
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Yangtao Li <frank.li@vivo.com>, Ozgun Kultekin <ozgunkultekin@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org

On Mon, 2026-12-07 at 15:36 -0800, Viacheslav Dubeyko wrote:
> As far as I can see, v3 breaks the first insert into an empty B-tree on
> a healthy volume, and some of the new error paths get the node
> reference counts wrong.

Confirmed on a fresh mkfs.hfsplus volume: with v3 the first setxattr
returns -EIO although the attribute is written, and the same happens
after all attributes are removed.  v4 addresses each point below.

> The pr_fmt in include/linux/hfs_common.h already adds "hfsplus: ", so
> the new messages print "hfsplus: hfsplus: ...", for example:
>
>   hfsplus: hfsplus: invalid record length in node 1 record 1
>
> Please drop the "hfsplus: " prefix from the new messages here and in
> hfsplus_attr_key_valid().

Done for all four messages, including the existing "Invalid key length"
one in hfs_bnode_read_key().

> Only a node with a parent needs its parent's key updated, and a non-
> root
> node cannot be empty before an insert, so something like this should
> work:
>
> 	if (!rec && new_node != node && node->parent) {

v4 uses this condition.  With it, the first setxattr on a fresh volume
and the one after removing all attributes succeed, and fsck.hfsplus
reports the volume OK.

> Also, if hfs_bnode_read_key() or hfs_brec_update_parent() fails here
> after a split, the early return leaks new_node.

v4 returns through a label that puts new_node, which is NULL when there
was no split.

> This makes hfs_brec_remove() return errors from
> hfs_brec_update_parent() that were ignored before. Should we do
> something about it?

I think hfs_brec_remove() should keep ignoring them.  When
hfs_brec_update_parent() runs there, the record is already removed, and
callers such as hfsplus_delete_cat() would skip their own bookkeeping
for a record that is gone.  hfs_brec_update_parent() still stops before
it writes a zeroed key, and the bad record is logged.  v4 restores the
old return in hfs_brec_remove().

> Since the goal of v3 is to fail cleanly on a corrupted volume, these
> paths need a common exit that puts the nodes it holds and leaves
> fd->bnode valid for the caller.

v4 adds that exit.  On error, hfs_brec_update_parent() puts the parent
it looked up, new_node and the node hfs_brec_insert() left in fd->bnode,
then sets fd->bnode to node, so hfs_find_exit() drops the last
reference.  The older returns after the parent lookup and the index-node
split use the same exit: they leaked the parent, and from the second
level up they left fd->bnode on a node that had already been put.

To exercise these paths, I made hfs_bnode_read_key() fail with a
kretprobe while adding attributes to a multi-level attributes tree.
With v3, the unmount then reports nodes that "still have 1 user(s)";
with v4 it reports none, and KASAN stays quiet.

> Please also run xfstests on HFS+ before the next version. The xattr
> tests would likely have caught the empty-tree failure.

I ran the quick group on HFS+ (HFS for-next with Ozgun's v5 series),
with and without the patch.  The same tests fail on both:

  generic/091 generic/128 generic/131 generic/260 generic/263
  generic/288 generic/338 generic/394 generic/441 generic/484
  generic/554 generic/740 generic/760

The xattr tests that run on HFS+ (generic/020, 037, 062, 070, 097, 117,
337, 377, 403, 486, 523, 533, 611, 618, 728 and 806) pass with v4.

Thanks,
Kyuwon
