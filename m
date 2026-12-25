Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161690;
	b=EcIrXuaIV5NMdApHNgw+0gsQDrQ+WiCiBeKHQAOfnJTDMfzVnz651JRo+AXD2eXqLRNy
	 aQv7+ZMURebc8vLz5SoAfJMvImMfFGkB9lpVrkP7eJ6lynKrzNcx2cZWZjtLXV567DpWN
	 Kw/wyGRuoUACCzXSdJG+Y+L3q+/7yWWe7njuj+QHWdQpYTRjgad/B0AMIAMJfyEFnUzIT
	 XbDQrRXrwiSrmQii+TqAJ4ZvE80FzWOFs8OgQDxkvN/4XfnQTLBw7QW/hrMbJtGBsJOzi
	 JvZ80FooalvbcdJtsGDdSnqah28Ns8CM3tQdwVt7V5Z6HOUjZq629RdPGoOF/CWQTJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161690;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GSXWU8OxzHUi3P+Nfl970bJ2dXkgh4c2XzbLWoaUqb0=;
	b=ZjteB2dWT+QMZlugWkaCF/h2kVFGqTsO2TaAp0/iVFcXCvdZhmhqxIWUTVWrKqSHweGG
	 yzxdNImNhI4AKI2/eQm8vVnQxiJjaCLW/ou71s6FM+judaZa0AlbFzStmgpwsR9OIhDkj
	 v8juyitBHGZcTBC3t4Nn8a8iGKkgqoQ4iY+cJ/YZbygOqKdC768NO98xm/ZzFmUiS6Jn8
	 Ac8LDlmS9fl/s5WSB+qWWAYLNuZ9iJdxGNWs+GlNp1uVIV6OsRvYQ7UQAoV7IUKcpH2R5
	 OAoGuUiXcFxGsrWIivDk0tWtAHz7a7JAHTTGzOm3bfjcmltoe3cc9Npsx9f8zyTszhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ljrry/9Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709FA606A320
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 01:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljrry/9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6B81F000D9
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 01:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798161685;
	bh=GSXWU8OxzHUi3P+Nfl970bJ2dXkgh4c2XzbLWoaUqb0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ljrry/9YJvWjIstggBXG2YreJatVHd1U+l66Mn2ksjJXHigMBH3wh8yGMSuYuxHdm
	 0oebjM/FpIOK1knD9dhSSwFkXlUp3kXygljVyBx6sDuwumZ5jM46kyIqGwwSdVOT4R
	 xFmrjnu2kGoqpaflilGgCBJQQeXtmxXGGio0BIEKttx1DmuCcSDRawVAlJU3KtXoQ8
	 hsQwz+1jJo9yYQra0JhO4bBOOOcUUiToou92axG6AdjjKpeHcW1HgcDgj/Hg0RE2xC
	 si6oAuA2ns2pCSeV4o9stKBcd2DjQVvOQ4i+6hmV7FIx3OzhmwZFQv/gr7HCVxty39
	 jaHR3MgyTE1hQ==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598f0c533fso458220566b.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 17:21:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH5DMWuvjRmFGlfFjK1qZUHgt6FObTuuwAzF1ZYOKqj8Ww2BO8mtz53UI1kbk2QCWov+gRfZz6k23OQppNd@vger.kernel.org
X-Gm-Message-State: AB4q+uFsnygzsFyJwej579DQOttVzBJTmG74KhnD6o4V01o0rvGY6M31
	Vz278EtyD42YgZ2C0vJhEtZ28+QTZGaAt9CXCgT/ppDt1TqHCeWg/SIepSbKcD0o6mpsV2GUK/q
	H0aM9wHfgeINmmLc87NGp384CBOetQ/I=
X-Received: by 2002:a17:907:3e02:b0:c42:5363:38dc with SMTP id
 a640c23a62f3a-c59ea8111b4mr649049066b.25.1798161683509; Thu, 24 Dec 2026
 17:21:23 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
In-Reply-To: <20261224103337.68840-1-zhuruofan.zrf@alibaba-inc.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 10:21:11 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8qRfGsQDUNOk4Ob+rXxkpLQ+bHyM5xWiTDMZZGMVU1aQ@mail.gmail.com>
X-Gm-Features: Aa3M54oTJhaWtOunArcgL1tUBJlzLR0rsvyQWsJU9pyhJQACI014a2Eo3bG-cvc
Message-ID: <CAKYAXd8qRfGsQDUNOk4Ob+rXxkpLQ+bHyM5xWiTDMZZGMVU1aQ@mail.gmail.com>
Subject: Re: [PATCH v3] ntfs: validate index entry node flags and VCN bounds
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
	Baolin Liu <liubaolin12138@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:33=E2=80=AFPM Ruofan Zhu <zhuzhuzhuzai@gmail.com>=
 wrote:
>
> ntfs_index_entries_inconsistent() does not verify that each entry's
> INDEX_ENTRY_NODE flag matches the index header's INDEX_NODE flag.  A
> malformed internal (INDEX_NODE / LARGE_INDEX) index root or index block
> can therefore contain a separator or INDEX_ENTRY_END entry without
> INDEX_ENTRY_NODE, and a leaf block can contain entries with
> INDEX_ENTRY_NODE set.  Paths that assume every entry in an internal
> block carries a child VCN (such as ntfs_ib_cut_tail(),
> ntfs_ih_reparent_end(), and ntfs_index_rm_node()) then read or
> overwrite the trailing 8 bytes of such entries (which may belong to
> the key or entry header) as a VCN.
>
> In addition, ntfs_index_entry_inconsistent() checks key and view-index
> data bounds against the full ie->length without accounting for the
> trailing 8-byte VCN when INDEX_ENTRY_NODE is set.  A separator entry
> whose key or data extends into its trailing VCN can have its payload
> corrupted or interpreted as a VCN, and ntfs_ie_dup_novcn() in
> ntfs_ih_takeout() strips sizeof(s64) from the entry length, leaving
> key_length or data_length exceeding the allocated entry buffer.
>
> Enforce that every entry's INDEX_ENTRY_NODE flag matches the index
> header's NODE_MASK in ntfs_index_entries_inconsistent() before VCN
> validation and the ntfs_ie_end() break, matching fs/ntfs3's
> index_hdr_check().  Also reserve sizeof(s64) for the trailing VCN in
> ntfs_index_entry_inconsistent() when INDEX_ENTRY_NODE is set so keys
> and view-index data cannot overlap the child VCN.
>
> Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
> Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
Applied it to #ntfs-next.
Baolin, Let me know if you want to add your reviewed-by tag.
Thanks.
