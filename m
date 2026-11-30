Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071122;
	b=eS4G2MM4BMyYJ0ak9oTqE9U1078grS3BmiVgCfCnuOxI9VqFRosAUHq5FcGe4Lhtj+0p
	 sqqMV91/DpwLGjHWzvRetGn8PHt+JSYI6QJf2mXwpytKuTi+bxCYMMbtF0CJprbYnokY6
	 7pcq/u+RbEFfzXxWSAsb0YxkB18zZ3fHyQD7cVCxRHuaVeZn7PE5wdo/7IozPS0V5Jryj
	 24xL3eNA4Xb2J0C4rAWxEvbuJoIDgAHfiesKmC306fV6uz8BFOzMsXbxy8np3by1rx09+
	 s29e+Xf2auj5b7wTbf7FRP8kdmtHIKDO/TQkD+kHEwjACeEpDKdbk/eTjjSNaUIYdhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=VA5F91oqujVlKuDc8RMsvGCDLCRv87oa7Y2SFdOHFm4=;
	b=u3SzP+Pn19QBQ7xKwTH1/YtdNfUVKBEuHgS1AOMzPfviFFE3iIT6WWghbbQGJWGppvVe
	 wRuJceFdf0+3zd7iB+k7SE4vrYC3hVY+Rx9GRL7A1VLL6VvNVkVDV5ifgdMxbwSx3YNJc
	 8OzWiVkmQEjDQ7z1N+5PMyhwkXHIZ/jM5DKwj19uuNZd8eqd/BciPpV0KK/Dpm3aPzbTl
	 h66t2hI/BhwbaVTlzsCdI5hhKlOuIKOb9fgLRLUOhXFHXbdshC65+7zEy7L3JDswM6jk7
	 lSnADte2n1g425DpWNuMV3uUJrKJ6PUBSaQK04Aig1P7LlTuKY1cjP9ea2vWLZRE4ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IENJW7mM;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE39606A320
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 20:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE39606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IENJW7mM
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67c24619b19so537699d50.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 12:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796071120; x=1796675920; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VA5F91oqujVlKuDc8RMsvGCDLCRv87oa7Y2SFdOHFm4=;
        b=IENJW7mMJHuqSly6YeJuIQvg3sTzGCfZS9+ZDrc8ILtGbjlxS60dyvO/O791JsGBvi
         fjEjYVG8j2ugrnQcVBnh77F3sdCmVj1zrevRU3lOr2sgRIYGUylyjzCYZLuzeZGY0+JV
         +XL4ffBpPY9zhLkC+k1rXHf8jDZrrmSre32A5e31J8j5WvkMxh3aXWu3JoIZIPTo7dIk
         DRCqq+nrrZsqaJmcRbBKayj1lcKVAbChgMwrn69YbEiPHUCGNSjQ/RRiIV6pXWNEvXZ5
         0V6sr60inrvzF22gMZEo7R+/zefl19H1tdgzlpXicd1Cf3t0MaEjl1uRZZI7aM7+WPwX
         6nqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071120; x=1796675920;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VA5F91oqujVlKuDc8RMsvGCDLCRv87oa7Y2SFdOHFm4=;
        b=0BRiGlVW6gvFWLOr7Yu7S4imNt6KMjp2587c/zI04cicntxVMSKcWN2lXEHuvPUmmJ
         l5E7eeguj5OVATgMnN2PXHvAyTtcalBRbE+O5ay2a0q55c87trP/WlRx8M05Nw8y4D+3
         07GEsdYy7l9qPsZbnBgBgtnBhB3TDftzaZoxm2ta/ir4fFZ0cLDTlnTFRhMKXCKcGPVh
         U5uhLI0f0dCqb5yXO/9tNGz3/njyVp0T5TJGYaqzi7srnYBiGxet4ZKK4iveGS8r8w3H
         2N5XzRH6p3mCmDVFezXryL66nbJzPyuE4ftIcFPzkLhVyZgpVopASNy3rKeWNQmcnlxf
         BIaw==
X-Forwarded-Encrypted: i=1; AL+hErEndO5rJjc/kvkWodQR/krw528hXuNiZvirRfI7+iP0eqlQUVcRJWOE8NAo8NpxVBt8jj5vTP0vQSQWXwJ8@vger.kernel.org
X-Gm-Message-State: APuU4Z+K73NPtspQVUjn2OJ0NWbtBUaPjAz7IySjNyVALM4Ith/HvFMh
	deRr4BySX53KsLlillRqlwbB13aHYUXl2TqMr/cE9DnIIQOn9IJYnsmpj0whAuOInYU=
X-Gm-Gg: AZFdTZdrkGpER5nR9ZhzlL0YeL5LXiFaUGA/4niABBuNzi5YodifyUf4TfbHlGdHq6d
	k6joAc3KM2Vl0Ugb1AevCpEPsRAPOXtJizk4+FDy32oNUY8XTNIAF3IF4Q+lijJOKg3WY1ummFc
	XU7Mxx/jS3YDVMlrWegEUwdyjr/vhI99ecUXrZNqFJSNHr4TJjJnsmkfM/8UIF3ebasp2eNswfX
	i+HnDTQhUprbkDMyDXyvOZZWo0QWaAoyFcUmI7J52ZpBJ4F0/5n+B/gqOHe/sqld+QquP63iz1m
	LMEU+sWAq4nLenI0qz5RGFMlzrC7VmW0aJ7SjKi5jAbZq/MO/sHuKUEvHH+Pka5f9u9nsHSWfuM
	NcV4R7HJe6NuKvCjuaNlmT+JfGozSW7U8fk2rTYpt6gz/pjT62dX8jyIEulmgpuk895nhOhLoip
	UvtS3OZ0gAgZt1+Rbd8vaPVfjE1WFVinAhyFtCDcaA8cJYjyEYCow2oQ/QuweUotzcYetI0w56N
	qcSbvbGwlo3abxoXqVqYj/UNxWVbguL/BD/ot96oZAehcH3DhPOkHT8VBbcXfSnyLfPKwL7G01X
	gkP0t8W7jOKRvfBg2HcCUqPjVrUPiaRrKxFD4Ac27duixp1oE8gCfcjdwp472A90k488QJ71LjG
	ZuiugZ7ZSuqr0XEeK5KQOK3BMu5Qjm4YINF6mSHNBReTUsejFNPIZhCeAtp7A+h4SwEpJJqg=
X-Received: by 2002:a05:690e:440f:b0:67d:b6d4:444 with SMTP id 956f58d0204a3-67df4410b8emr12191305d50.34.1796071120212;
        Mon, 30 Nov 2026 12:38:40 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:2180:2437:3f85:6ff6])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b7502sm15787468d50.20.2026.11.30.12.38.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:38:39 -0800 (PST)
Message-ID: <26bf2beb0e958385812405d43eed469333f31b94.camel@dubeyko.com>
Subject: Re: [PATCH] hfsplus: bound B-tree map node traversal
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: shaos <shawnq1@163.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 12:38:38 -0800
In-Reply-To: <20261128082828.3075144-1-shawnq1@163.com>
References: <20261128082828.3075144-1-shawnq1@163.com>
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

On Sat, 2026-11-28 at 08:28 +0000, shaos wrote:
> Hello,
>=20
> hfs_bmap_alloc() follows the next pointer of each B-tree map node
> without
> checking for a cycle or an upper bound.=C2=A0 A crafted HFS+ image can
> make a
> full map node point to itself.=C2=A0 Mounting the image then loops in the
> allocation-map scan and consumes CPU; the mount task remains alive
> after
> SIGKILL.
>=20
> The reproducer creates the image and tests a self-cycle, a non-cyclic
> full map, and a normal map.=C2=A0 The cycle hung in two vulnerable runs.=
=C2=A0
> The
> non-cyclic full-map fixture returned -ENOMEM when it reached node
> 8192,
> without hanging; the normal-map control mounted successfully.=C2=A0 With
> this
> patch, mounting the cycle returns -EIO promptly, and the normal-map
> control still mounts successfully.
>=20
> The issue requires a privileged writable mount of a crafted HFS+
> image.
> It demonstrates a local denial of service, not memory corruption or
> privilege escalation.
>=20
> Tested source revision:
> HEAD commit:=C2=A0=C2=A0=C2=A0 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> git tree:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fe970b05333fb8e41da21e9e289=
f652abcc7cba7
> source version: Linux 7.4.0-rc4
> compiler:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gcc (Ubuntu 11.4.0-1ubuntu1=
~22.04.3) 11.4.0,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 GNU ld 2.38
>=20
> console output:
> https://gist.githubusercontent.com/shaos26/9280cbfdae1690b6b20c86bfe0c8db=
8e/raw/131205d3de25b8c5fe42864362c6e2e1009f90a1/console-output.txt
> kernel config:
> https://gist.githubusercontent.com/shaos26/9280cbfdae1690b6b20c86bfe0c8db=
8e/raw/d63b446bf570fc993d04b3ffeae979b3db4a6eec/kernel-config.txt
> reproducer:
> https://gist.githubusercontent.com/shaos26/9280cbfdae1690b6b20c86bfe0c8db=
8e/raw/d734030b8907670c9aefd748bd6663d894d828a2/poc.c
> initramfs init:
> https://gist.githubusercontent.com/shaos26/9280cbfdae1690b6b20c86bfe0c8db=
8e/raw/ce28f3f2f53dce541ad5cb7f5b110a378af9e2e6/init
> patched-kernel config:
> https://gist.githubusercontent.com/shaos26/9280cbfdae1690b6b20c86bfe0c8db=
8e/raw/d204ab19c4a8824c83293b94741f80cc0fa52b0a/patched-kernel-config.txt
>=20
> Build the kernel at the tested revision with the attached
> configuration.
> Build poc.c statically, place it at /poc in a minimal initramfs, and
> use
> the supplied init script as /init.=C2=A0 The initramfs needs a static
> BusyBox
> at /bin/busybox.=C2=A0 Run the cycle case with:
>=20
> =C2=A0=C2=A0=C2=A0 gcc -O2 -Wall -Wextra -static -o poc poc.c
> =C2=A0=C2=A0=C2=A0 mkdir -p rootfs/bin
> =C2=A0=C2=A0=C2=A0 cp poc rootfs/poc
> =C2=A0=C2=A0=C2=A0 cp init rootfs/init
> =C2=A0=C2=A0=C2=A0 cp <static-busybox> rootfs/bin/busybox
> =C2=A0=C2=A0=C2=A0 chmod 0755 rootfs/init rootfs/poc rootfs/bin/busybox
> =C2=A0=C2=A0=C2=A0 (cd rootfs && find . -print0 | cpio --null -o -H newc)=
 |
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gzip -9 > initramfs.cpio.gz
>=20
> =C2=A0=C2=A0=C2=A0 qemu-system-x86_64 -m 2G -smp 2 \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -kernel <linux-tree>/arch/x86/=
boot/bzImage \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -initrd initramfs.cpio.gz \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -append 'console=3DttyS0 rdini=
t=3D/init pocmode=3Dcycle
> lsm=3Dlandlock' \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 -nographic -monitor none -no-r=
eboot
>=20
> The init script runs /poc with the value of pocmode.=C2=A0 Repeat with
> pocmode=3Dnormal for the successful mount control.=C2=A0 The no-cycle
> fixture
> is also available as pocmode=3Dnocycle.
>=20
> Bound traversal by both the B-tree header's node count and the number
> of
> complete nodes that fit in the tree file.=C2=A0 This prevents a malformed
> header from permitting an unbounded walk:
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: shaos <shawnq1@163.com>
> ---
> =C2=A0fs/hfsplus/btree.c | 13 ++++++++++++-
> =C2=A01 file changed, 12 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/hfsplus/btree.c b/fs/hfsplus/btree.c
> index bd4dbdbc8f98c..7aff41420c098 100644
> --- a/fs/hfsplus/btree.c
> +++ b/fs/hfsplus/btree.c
> @@ -534,6 +534,7 @@ struct hfs_bnode *hfs_bmap_alloc(struct hfs_btree
> *tree)
> =C2=A0	struct hfs_bmap_ctx ctx;
> =C2=A0	struct page *page;
> =C2=A0	u32 nidx, idx;
> +	u32 max_nodes, nodes_seen =3D 1;
> =C2=A0	u8 *data, byte, m;
> =C2=A0	int i, res;
> =C2=A0
> @@ -543,6 +544,9 @@ struct hfs_bnode *hfs_bmap_alloc(struct hfs_btree
> *tree)
> =C2=A0	if (res)
> =C2=A0		return ERR_PTR(res);
> =C2=A0
> +	max_nodes =3D min_t(u64, tree->node_count,
> +			=C2=A0 tree->inode->i_size >> tree-
> >node_size_shift);
> +
> =C2=A0	nidx =3D 0;
> =C2=A0	node =3D hfs_bnode_find(tree, nidx);
> =C2=A0	if (IS_ERR(node))
> @@ -592,8 +596,15 @@ struct hfs_bnode *hfs_bmap_alloc(struct
> hfs_btree *tree)
> =C2=A0			hfs_dbg("create new bmap node\n");
> =C2=A0			next_node =3D hfs_bmap_new_bmap(node, idx);
> =C2=A0			hfs_btree_write(tree);
> -		} else
> +		} else {
> +			if (nodes_seen >=3D max_nodes) {
> +				pr_err("invalid btree map node
> chain\n");
> +				hfs_bnode_put(node);
> +				return ERR_PTR(-EIO);
> +			}
> +			nodes_seen++;
> =C2=A0			next_node =3D hfs_bnode_find(tree, nidx);
> +		}
> =C2=A0		hfs_bnode_put(node);
> =C2=A0		if (IS_ERR(next_node))
> =C2=A0			return next_node;

If we have a corrupted HFS+ volume (Allocation File corruption here),
then we should check this during the volume mount. This fix has the
wrong place. If volume corrupted, then we cannon operate with the
volume. We should mount the corrupted volume in RO mode or reject to
mount it for the case of severe corruption and to recommend to run fsck
tool.

Thanks,
Slava.
