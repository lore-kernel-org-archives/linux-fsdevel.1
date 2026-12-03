Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341922;
	b=U6DHdfu9vDNcCOwFC4cMf8EAFofKZ/pMF8jPFZ5KBdbIjsbqg9IyUEi5fy8LlhAXjf7z
	 ybN1Cmo7B2QU5cuffvmeLKm09ZV5RNl9Vdd3fAJrlhajqy4R7Xups0PqzHSMa5z6t0cQB
	 fyPRhueRIpD9hXl3OPcxsOMKBxnWn0mREFW4j43nOPS/fZGua79ff2z4J5lm3f2f/whyr
	 3QevUt2Mob7rCc6qQ1Tz6M/AivinEuP03JvXf2eIuN3+QhPwuLj4pppXKrQ9VZCnHZ3F4
	 /78nl4uf1iU2ee0/vd9X4jjJeq+qNmdjeT1WDV615AFWpM9AWq81r6ss37JiTVUGrWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=oEcHEPQ4IQQPK44ByK5FmfyCJcDo+jAu4fGVdQgFBo0=;
	b=aviMXEk0iV+tL5X1uoEHcE+nbyuzYmh38Tx8m+227/nEJK17AeDUctOHsQzLssEX2lDe
	 xQfAnZZ1Pkz2fTZ1lcKlkgAekgafLPNjedKvh0zfjeYmINZtretmYtggfiTZK/hwYUsl1
	 xoBfMYw2ySTl3yUK/J1Ip+qxPJQ7tSxB9ZrdHV9CEVTyqCujaZcvKBFw7GqbmlxGxLEKI
	 7U+w41V/tJJd+e2yee9Bzu2Yzi7ANfGiUa5AcI/nJ9QCJzfIAQ5MviumatRI/cn8CKYKV
	 hOCcz/0h5XViFXD2O5fA1eoX1FRWTkt3qBujfhynKoWxIsgnmUyem7OFmYI/fCbPUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OqtIbqTq;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BF4606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 23:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BF4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OqtIbqTq
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4efdc8c20so2316927b3.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 15:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796341921; x=1796946721; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEcHEPQ4IQQPK44ByK5FmfyCJcDo+jAu4fGVdQgFBo0=;
        b=OqtIbqTq9cWNvmFuaT/vzx08W4iWRMiw2iR1MG6LwN9hrngZyiJDj3OBZVHPbdwhW6
         ic9KSyE4p+BtmnBqFytE7cKcUPVoiFXd8fxfSjMOx7yhAzPzHaGzGe4vyeZxMoy7ICWs
         R+wbVSGK4gRE1F9iVFwH3Mh17Kzgf6XFt0uM2Q7Z23H/veqeMYxTvU5EmIV+Fwb2V4jT
         eP9uP4pC4X+DFeBNEPG3Js5xQ2rpiiArqvbd1cLXAOAKkkPKDBIakKhu6ZynHPTsD/1g
         QrQ5aii8EfGFrcEfJQIbUvK3HWvTiZoTBAJLqCPpE1O2JYOpbnWDv9gZid0647lnx3QR
         POjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341921; x=1796946721;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oEcHEPQ4IQQPK44ByK5FmfyCJcDo+jAu4fGVdQgFBo0=;
        b=QcR655UxjHTGWWmkdWUDB4OTSF01VXzXOEJ9pGuOFaN+Tjgkn3xPeHaw97OQLYHD0F
         jIkKxatQk783GciBh0YePelrncz5CA3KG3Lu5polW5NHLUXWt/AUI7Ci7AElP/AtwdXa
         jcmr53FuwP9O7a4u6kCqxBVj5B8zVUmCI0MUSivuRnHFyqY10DOKUcAfosNZWX50xBb0
         KntsCxQlvnZW+vQCruGkaOGo64qCVevRUsOJsrGaJzjPUgQvN+NIOkxfY3St9ZZXadPZ
         U/wVMTsDaX9ta6CEwciZ9/N3MoziIMm1cxM2dIZAG6JIuQBmieb9xSqXOVQAIqkeZxkh
         JTZg==
X-Gm-Message-State: APuU4Z97GuP864SbsgdZIjdNBlP4uzVPfMlJSLwgDRTkBPQLB8SNg/Ly
	GesrDdOdH1+qx2I7dQrVyQ71GkP8bcc4JTEHxI77rIm/SFkl8MUvEkjbP2tjX1dBBHk=
X-Gm-Gg: AZFdTZeRsctM1o6nYU1ZRw/docZBxmCfuH7335IGwzeTPh7luwGVDHRmYS0WWZrBDTG
	F89iEbDo04JpCkRwwA0SMcfdV1KLR95NmLZNLps/LKJFBn69g+tTYAxvIY6c9G6fWro266RAzHv
	4w+LZI9VCtzGcD5/txJ00QnIz3AfoGHqPediTn0UdpoGkkmh01nRO2J8OVMpmCbcNdCYK9ncKC2
	PvDfS+2unuCG54nrGWZ7U7/axpWo4wlHAkVZJ5f0UC3gIQxllTXwnMKJQhbPrBveVjFBlhZnsUh
	wXGvjHIqAAToF1tofFECkfzGxEM1xy3beDf5dHMyGBHkr2oRwhFwu4GzkrwuzwNfgjVwqsl+cyd
	gBudECRSLDY9cmnfVdeLsq4J7RaCfD+3tL7+2d7hMcdpBzXc4R0Xo7mY8imSpgD9+UYOkxIAP9h
	zHKnM7yJxk2TWMtuuYfz/kS76gdzxPlnxEb91lTCajmKZxVpJ4A8cvRa7Zt0TcqvRhN5NAvWZ13
	AtWsDooOWyEP3g+LmR3mqCK2+1IfH5+4EzV+IetbPlFUvm0X3fzw612O+Gs0FGzu18qOET8+n3Y
	PFDuTpBvmikyC5uHWg53loIVZLH7mL0O7HfPN8RHoFYssrOLXxT3matCxvK0j6RnJemxgusB9Lq
	yp9BCH5qsRyyw+1PZ7F8Klfcrtg2yzHjcVOZiXzOE6E0IP1OXqHVMMzVogaCPVfMdcKfqRJ6pgM
	W6C2NbCVI3KZsi41NU5xE=
X-Received: by 2002:a05:690c:c96:b0:8b3:1fab:fbdc with SMTP id 00721157ae682-8b660de5d2dmr2692387b3.64.1796341921316;
        Thu, 03 Dec 2026 15:52:01 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:8a82:9efd:4df6:308d? ([2600:1700:6476:1430:8a82:9efd:4df6:308d])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm2617167b3.0.2026.12.03.15.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:52:00 -0800 (PST)
Message-ID: <1eff926161520f9dd05def25e20bfd4e6c97fc20.camel@dubeyko.com>
Subject: Re: [PATCH] hfsplus: validate attribute key name length
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 03 Dec 2026 15:51:59 -0800
In-Reply-To: <c2d95803c40af074c4ea04773aef31b6b1fb9d3f.camel@dubeyko.com>
References: <179619831256.1663618.16544869010167759924@skku.edu>
	 <c2d95803c40af074c4ea04773aef31b6b1fb9d3f.camel@dubeyko.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-03 at 15:34 -0800, Viacheslav Dubeyko wrote:
> On Fri, 2026-12-04 at 01:48 +0900, Kyuwon Cho wrote:
> > An attributes B-tree key carries both an outer key length and an
> > embedded
> > Unicode string length. hfs_brec_keylen() bounds the former, but
> > hfsplus_attr_bin_cmp_key() trusts the latter. A corrupted
> > attributes
> > tree
> > can therefore make hfsplus_strcmp() read beyond the key buffer.
> >=20
> > Require the embedded name length to fit the format limit and to
> > describe
> > the same key size as the outer length before copying the key out of
> > the
> > B-tree node.
>=20
> Thanks for the report and the patch. The issue is real. The
> attributes
> tree's max_key_len is fixed at HFSPLUS_ATTR_KEYLEN - 2 by
> hfs_btree_open(), so the key buffer has room for only 127 Unicode
> characters, while hfsplus_strcmp() clamps the length to
> HFSPLUS_MAX_STRLEN (255) only.
>=20
> However, I believe the fix is incomplete. Please, see my comments
> below.
>=20
> >=20
> > Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by
> > records in attributes tree")
> > Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> > ---
> > The issue was found by an LLM-guided test generator that we are
> > developing as a research prototype.
> >=20
> > The reproducer creates and mounts a crafted HFS+ image, then
> > removes
> > a
> > file whose attribute record has an embedded name length larger than
> > its
> > key. Mounting the image requires root in the initial namespace.
> >=20
> > The decoded trace is:
> >=20
> > =C2=A0 BUG: KASAN: slab-out-of-bounds in hfsplus_strcmp
> > (fs/hfsplus/unicode.c:107)
> > =C2=A0 Read of size 2 at addr ff11000012fa4a18 by task test/116
> > =C2=A0 Call Trace:
> > =C2=A0=C2=A0 hfsplus_strcmp (fs/hfsplus/unicode.c:107)
> > =C2=A0=C2=A0 hfs_find_rec_by_key (fs/hfsplus/bfind.c:90)
> > =C2=A0=C2=A0 __hfsplus_brec_find (fs/hfsplus/bfind.c:129)
> > =C2=A0=C2=A0 hfsplus_brec_remove (fs/hfsplus/brec.c:224)
> > =C2=A0=C2=A0 __hfsplus_delete_attr (fs/hfsplus/attributes.c:339)
> > =C2=A0=C2=A0 hfsplus_delete_all_attrs (fs/hfsplus/attributes.c:444)
> > =C2=A0=C2=A0 hfsplus_delete_cat (fs/hfsplus/catalog.c:415)
> > =C2=A0=C2=A0 hfsplus_unlink (fs/hfsplus/dir.c:400)
> >=20
> > The patch was tested on v7.4-rc5 and rebased onto the HFS tree
> > commit
> > a2c27efbbd43 ("hfsplus: fix UAF in hfsplus_cat_write_inode()").
> >=20
> > =C2=A0fs/hfsplus/brec.c | 12 ++++++++++++
> > =C2=A01 file changed, 12 insertions(+)
> >=20
> > diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
> > index f416e562d439..b75dbadbab9b 100644
> > --- a/fs/hfsplus/brec.c
> > +++ b/fs/hfsplus/brec.c
> > @@ -66,6 +66,18 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16
> > rec)
> > =C2=A0				retval);
> > =C2=A0			retval =3D U16_MAX;
> > =C2=A0		}
>=20
> If the outer key length is too large, retval is already U16_MAX here,
> but we still fall through into the new check and print a second error
> for the same record. Could we return early (or use else if) here?
>=20
> Frankly speaking, the function becomes grow. We need to refactor the
> code. Even now the code looks not very clear.
>=20
> > +		if (node->tree->cnid =3D=3D HFSPLUS_ATTR_CNID) {
>=20
> We check tree CNID in multiple places. Probably, we need some helper
> function(s).
>=20
> > +			u16 name_len =3D hfs_bnode_read_u16(node,
> > recoff +
> > +				offsetof(struct hfsplus_attr_key,
> > key_name.length));
>=20
> The record length (len) is not checked against
> offsetof(struct hfsplus_attr_key, key_name.unicode) before reading
> the
> name length. hfs_bnode_read_u16() stays within the node, so this is
> not
> a memory safety issue, but for a short record we read the name length
> from the next record or from the offset table. I would prefer to
> reject
> such a record explicitly instead of relying on the equality check
> below
> failing by accident.
>=20
> Frankly speaking, logic looks confusing. I think we need to make the
> code more easy to understand.
>=20
> > +
> > +			if (name_len > HFSPLUS_ATTR_MAX_STRLEN ||
> > +			=C2=A0=C2=A0=C2=A0 retval !=3D offsetof(struct
> > hfsplus_attr_key,
> > +					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 key_name.unicode) +
> > +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 name_len *
> > sizeof(hfsplus_unichr)) {
>=20
> It looks like we need a dedicated function for this check.
>=20
> retval !=3D offsetof(struct hfsplus_attr_key,
> +					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 key_name.unicode) +
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 name_len *
> sizeof(hfsplus_unichr)
>=20
> Are you sure that this is correct? This logic is complicated and
> require more clean code.
>=20
>=20
> > +				pr_err("invalid attribute name
> > length\n");
>=20
> Could you please make the message more informative? For example,
> the name length, key length, node ID and record index. It would help
> a lot in analyzing corruption reports.
>=20

The main problem: hfs_brec_keylen() is not the only path that copies
a key from a b-tree node into a key buffer. hfs_bnode_read_key() reads
keys into fd->search_key without calling hfs_brec_keylen():

  - hfs_brec_insert(): updating the parent key (brec.c:151) and reading
    the index key from the new node after a split (brec.c:169);
  - hfs_brec_update_parent(): brec.c:467 and brec.c:479.

Then __hfs_brec_find() compares fd->key against fd->search_key, and
hfsplus_strcmp() trusts the name length of fd->search_key as well.
During a node split, the first record of the new node has been moved
from the old node and has not necessarily passed through
hfs_brec_keylen(). So I think a crafted attributes tree with a
setxattr that triggers a split could reach the same out-of-bounds read
via fd->search_key.

Could you please move the name length validation into a small helper
and call it from both hfs_brec_keylen() and hfs_bnode_read_key()?

Please also note that Ozgun Kultekin's series ("hfs/hfsplus: pass
the key buffer size to hfs_bnode_read_key()") is changing
hfs_bnode_read_key() right now. It would be easier to rebase v2 on top
of that series.

Finally, could you please share the reproducer (or the crafted image)?
It would be useful for checking v2 and for regression testing.

Thanks,
Slava.
