Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890045;
	b=vVT5fPHY/i10Q9l8LK1zOBFZzUes1UWklWzdlRdTYC4rZsBWAQ4mKFONDeonLA+5xhMj
	 qjwEebPHdB/MfdZ17sPjZqFrtSAtXmchVWbpti4Zqs8oyKdahGdNIRtf7jYw2OsT097Ve
	 Mtci21d1SumsiBELcPrC8/K/QuM/98rgHcpiPeij+sP0FkyUCSJSWookNnjmkKASl5jJn
	 +YUOxQ07ehZLaILodyRSdtJ2rb+0Oli+lvvlmJ8nFRsqrQLYmtsuiCeBvoeGmQTZy5Lzs
	 AXMjyfSHBSlOuteDVqO5V7masgk4Hgcf2OA/4uvk3dLQJ84KAcW/S+6WX+4ItJ2+z0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890045;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=PJ0tVbb94qdqkauEtzcJ/lKaUkZPTH5ctdu9bT4B5m0=;
	b=IWoQ5J7JWNZaNZ7zkdxXJE+39BZxxmPmQoRnkVjLr0FqXEG7ePmSxBKJFc2/0U0R8Esm
	 AVwYbaI20iqA3q+Lr6TZBOAZSki1MpfOzmcrqFn8q1+cAsBYyWCIwbyMmq7kXs7gITRiT
	 oh4WJPn8NKfPrrwDUBC9afQeJUDM0UW6YSmyLuOd0ii0Y/8ya4KCHCJyHh8XG/qPOOLXe
	 A7XoVF+O3n8dzKwrsRLhmj/uf7OcUeXK0Z2EiJb+K00wMyP76o8ux4LA0yuRr5tfdLYdV
	 A6h38e7PAA6L33Grl5Y3ciBn1NrCqRbZoBpxI6euipil2OQQRZ+ShipEFserjJ6LXMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="KIz/yvem";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=YzFSdlaT;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E201606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 08:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E201606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=KIz/yvem;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=YzFSdlaT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796890036;
	bh=emRVS9783MdgTxxzO7olFjFWrj404VA9uxuiTTTZf8M=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=KIz/yvemlhHGjBX4saCYeGkb3X4wBHRZVUXl7D8/m52E/e6Ykk8Zj/R6lCBHCZTL4
	 ZIkgoWBDqKrDVfQgJU6vED840BCimOonLfuUzzsUxir2cBbdLpJfTUUBW44fpvXZlv
	 B6uUHuvxiZRy6gGmpeiM7FhtvPHh0bSeA3zrLALBmam5JH7rpklQELvrdFrfpqt6Og
	 Sd9mloOdfWGeqgnJ/VDAN5GwZHXQOMTCiILdP76axFx3wkQrrKdqQaYmsOHl9xVH6Z
	 cY9hPqpGObU9h8e//bwqH0ePLmVEfH/mrve4Br6VIz2GbkRZVj/rkoCl8MpiqImGfA
	 AE9v8oBlMkYxg==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id NRBqHZnNQuK7C1oA6tBO8w
  for <linux-fsdevel@vger.kernel.org>;
  Thu, 10 Dec 2026 08:07:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796890036; bh=emRVS9783MdgTxxzO7olFjFWrj404VA9uxuiTTTZf8M=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=YzFSdlaToq/NxfeVeYWXCj1gcHNqIXx4Tt4B7XlEZurNrmIcdrwgRJtSg1W4RlJpj
	 +JoZXdZ9hz5HR7gPYeXGa7MPic8b0c6PLenS3O7oVRGx2UyG++PmJVitCiLQY9C2G3
	 VR54pbuh/5KVX6K+VR8ev5lDWjVUgMOdKAT7VtcjhAdksqhe54UXa6z3zsUrpvNr6g
	 0uQvqbRWaic7fxEUGEfszXtErgVZNWxw3Zw220dDWVwg4znUkvLkeNxb8QcQr7e1Lr
	 pICm1pxIqaKWmuc1jI7WRSuKgbab4iMlN+AI6Yvyxp9DdlVVGCaVke7v8hCo8nev2r
	 vpEayqOnQac/A==
X-Session-ID: YIj904q0R-6TUU8dX95nuw
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: udb9aAMlFqJZ+Hm9KqMX+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id YIj904q0R-6TUU8dX95nuw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 10 Dec 2026 08:07:15 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Date: Wed, 09 Dec 2026 22:12:14 +0900
Subject:
 Re: [PATCH v4] hfsplus: validate attribute key name length on every read path
Message-ID: <179682193412.2013814.43212034135548396@skku.edu>
In-Reply-To: <3f446750bfcf166aca9214a6aa4750979c95841d.camel@dubeyko.com>
References: <179672579464.2041177.14929362768468661331@skku.edu>
 <3f446750bfcf166aca9214a6aa4750979c95841d.camel@dubeyko.com>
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

On Tue, 2026-12-08 at 16:17 -0800, Viacheslav Dubeyko wrote:
> The stress test also found an old bug that is not related
> to your patch: listxattr misses the first xattrs of a file whose xattrs
> span several leaves. hfs_find_1st_rec_by_cnid() picks the first index
> record with a matching cnid and doesn't go back to the previous child,
> which can also hold the file's first xattrs. The base kernel behaves
> the same way. I think that somebody has shared some patch recently
> related to this. But, maybe, I am missing something and issue still
> needs to be fixed.

I could not find such a patch on lore.  hfs_find_1st_rec_by_cnid() has
not changed since 2013, the only fix for it I found is a KMSAN fix from
2024, and the recent listxattr patches (truncated names, FinderInfo) do
not change the record search.  So it looks unfixed.  It is not part of
this series.

> All this block of code looks to me like key validity check. We could
> simply have special method or code here (something like this):
>
> switch (tree->cnid) {
> case HFSPLUS_ATTR_CNID:
>     hfsplus_attr_key_valid() <- Extended attributes key check
>     break;
>
> case HFSPLUS_CAT_CNID:
>     <Catalog record key check>
>     break;
>
> etc...
>
> default:
>    <default check>
>    break;
> }
>
> If it will be specialized functions, then we can assign proper:
>
> key_len = tree->max_key_len + 2;
>
> without checking the tree type.

v5 puts this switch in hfs_brec_keylen(), and hfs_bnode_read_key() now
calls hfs_brec_keylen() instead of repeating the key length logic, so
both read paths go through it:

	switch (node->tree->cnid) {
	case HFSPLUS_ATTR_CNID:
		return hfsplus_attr_keylen(node, rec, off, len);
	default:
		return hfs_brec_default_keylen(node, off);
	}

hfs_brec_default_keylen() keeps the existing checks for catalog and
extents keys, including max_key_len + 2 for fixed-size index keys,
without testing the tree type.

I did not add a catalog case.  hfsplus_strcasecmp() already clamps the
name length to HFSPLUS_MAX_STRLEN, which fits the catalog key buffer,
so catalog keys do not have this out-of-bounds read.  A catalog check
would reject a key whose name does not fit in its key length, and it
would apply to every catalog lookup, so I would rather send it as a
separate patch if you want one.

> I think that returning -EIO is good. But, potentially, it could be not
> volume corruption but internal driver bug.

Agreed.  v5 keeps -EIO and no longer calls it corruption, in the commit
message or in the log.  The messages state which lengths disagree and
where, for example:

  hfsplus: attribute name length 255 does not match key length 268 in node 1 record 1

which fits both a corrupted volume and a key the driver wrote wrongly.
A key longer than the caller's buffer can only be a driver bug, since
hfs_brec_keylen() limits keys to max_key_len + 2, the size of the
buffer from hfs_find_init(); hfs_bnode_read_key() reports that case as
"key length %u exceeds key buffer size %u".

> This min_key_len + 2 * name_len is not very clear. I suggest to have a
> special helper function or at minimum a good comment. But I dislike to
> introduce the hardcoded unclear values.

v5 adds hfsplus_attr_key_size(name_len), which returns
offsetof(struct hfsplus_attr_key, key_name.unicode) +
name_len * sizeof(hfsplus_unichr), and uses it for both the minimum
record length and the name length check.

> Nit: this message is also printed when the name length is fine and only
> key_len > rec_len fails, so it can point at the wrong field. Maybe
> check key_len > rec_len separately, before reading the name length,
> with its own message?

Done.  hfsplus_attr_keylen() checks, in order, that the record holds
the fixed part of the key, that the key fits in the record, and that
the name length matches the key length, each with its own message.

> Ditto. The same remark like for hfs_bnode_read_key().

hfs_brec_keylen() and hfs_bnode_read_key() now share that code, so the
separate checks apply to both.

> The res is variable for error code. This mess smells really bad.

v5 declares res on its own line, as hfs_brec_remove() and
hfs_brec_update_parent() do, instead of among size, key_len and rec.
If you meant something else, please let me know.

> This is older than your patch, but the result of hfs_bnode_find(tree,
> new_node->parent) above is not checked with IS_ERR(), both here and in
> the same place in hfs_brec_insert(). Now that out_put_new calls
> hfs_bnode_put(fd->bnode), an error pointer would also reach
> hfs_bnode_put(). Could you add the IS_ERR() checks while you are
> touching these paths, or in a separate patch?

v5 adds them in a separate patch, 1/2, before the key validation: the
unchecked lookups date back to the initial git import, and the fix
applies without the rest of the series.  hfs_brec_insert() now puts the
old node only after the parent lookup succeeds, so fd->bnode stays on
a held node, and hfs_brec_update_parent() resets fd->bnode to the node
it holds, as on its other exits.  2/2 then moves both error paths onto
the common exits.

To exercise the hfs_brec_insert() path, I made hfs_bnode_find() fail
with a kprobe for calls from hfs_brec_insert() while adding attributes
to a multi-level attributes tree.  The setxattr calls fail, the unmount
reports no node that "still has" users, and KASAN stays quiet.

The other tests give the same results with v5 as with v4: the first
insert into an empty tree succeeds and fsck reports the volume OK, the
forced hfs_bnode_read_key() failures leave no node with users at
unmount, the reproducer runs clean, and the xfstests quick group fails
only generic/091, 263, 563, 740 and 760, as on the base kernel.

Thanks,
Kyuwon
