Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164948;
	b=qQUZsKi/7ky1zGjkOakWJzqMacakreXycuvu5YnMPi2ZDOb95Tl8zKBPq4s7wnNWt2WR
	 56v2/R5g5uawn2YYZdSDZAySa9LRmNpn1LF4ukiBFiLbhRJeMra2nSQeEI2wwwtjgLgUt
	 w8vgmuSyDW2GepewVRMvbzWOkHwHLDx7VogMMM7VSc/7NTCfHJ5BO77OX5rdNmYa9U340
	 wqAT64B7BvWFMcCz1HrStkmtIdBdw8xIKNlG1L/D6aGEzHg4HsFAb43gQ7SCI+T7ypqXO
	 alDJ5T6sUup55prG/9LOPVSwUKLOy0wWPBuapiCMI4zALKSSqZpe3Eq4BqK1/0XLrVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164948;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RO4azXyCcHWkPRBbtuFiyqgGi5hoK1ZLUUI8Vm2xafk=;
	b=wWs7zwS7stMH/CLJUpDvMXiJGfTTuG3QJMtmgCLU5nm1+fhrUSwjtv/5rpHaJMhHcRM7
	 MqX04kAa/E3pqYKOjfrCPRYFMPp/7h6Ih80uuau1+/5qigc5jlh+5MOE72dW6oZqpby6s
	 guz6g2FOb1UMYfcwMGc+Z44eIQkdDFEAq6BQ3y1d7wmslnazmJlyvtxBwgHZtOLxQb2Gm
	 dgE0GEj/gj8DzB0f28UqPy45W7YwtqWOY9wREKedARYC5mxd6lUJ69Riz5RK1mPcsqDO2
	 HvrEZqv4Wl7B0AwY6EXyCGMBAGK5sEuncHStH+YVygi2hmynr8L7yvNurEkImD/Z8vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+l1edSB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7993A606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 02:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+l1edSB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198551F000D9
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 02:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164948;
	bh=RO4azXyCcHWkPRBbtuFiyqgGi5hoK1ZLUUI8Vm2xafk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=j+l1edSBqajJlpkyVeUw3VMMUY2jPnVpsHVYezmFBNZIlqDx0oJMGx919295GGzUT
	 TmBBpuVnbZtSRsEieDwkU1bAAytFWZkDPX6xF+kEPGZ1AVDgBeVFu0YZe0VMmjel9Q
	 WB9jmfLM9Oyzj7AObWScxmULnMGsO+qtRgnrhoespmRnpGCUQjkVLZb0A2MGMXlz5s
	 E90oKm6n0hMdbnsK2XVgka/6pklJKbQYpPNELVbUSz6+P2V+rX5KVd/jyk30it7J53
	 KXe5oBtE9mfBBaExQ/7og6dDN7aWVgVhor2OXCZGGUean7eTpdLYDg7TSlkNnz9zS1
	 LcSmE89eXApdw==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c566b9e2899so521245966b.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 18:15:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFk0JGk0RFCtQmrRy6XMVeraNL34wdXdtUHqLgYH0ThcvKBRpFVFZKvJtlHCsycBjCPyuGoGbnYf6P1o5tW@vger.kernel.org
X-Gm-Message-State: AB4q+uGxp5uun2cPDAH8C9Y3RjrPYftP0GeyiEfB21k86D2k9Myft/37
	SBkFyMU4w8F+AXRTNzFkHLD8U3lKUBBZUManCftwd4cPEz1EYpFGq89XcEIpSQVWw/w74DP27re
	20WtL/J3EAPnQy22/7QiwizP01qWX4hk=
X-Received: by 2002:a17:906:478c:b0:c4d:4e5f:b138 with SMTP id
 a640c23a62f3a-c59ea818facmr696062066b.20.1798164946783; Thu, 24 Dec 2026
 18:15:46 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
In-Reply-To: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 11:15:32 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8cf6VLOYbp_jbmbZzre6cUS4+9L00GrxYNfkf9y5xx5w@mail.gmail.com>
X-Gm-Features: Aa3M54rLBsxBjpns-X3RIbYNQZsVAO9us5BQHUUyLk4AOmbow-V5104CTdBBiOw
Message-ID: <CAKYAXd8cf6VLOYbp_jbmbZzre6cUS4+9L00GrxYNfkf9y5xx5w@mail.gmail.com>
Subject: Re: [PATCH v3] ntfs: validate collation rule of view indexes
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:15=E2=80=AFAM Ruofan Zhu <zhuzhuzhuzai@gmail.com=
> wrote:
>
> The $Reparse and $ObjId view indexes are expected to use
> COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
> rule makes the lookup path call the collation function with a key whose
> size does not match, leading to a stack-out-of-bounds read in
> ntfs_file_compare_values().
>
> Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
> loading the inode, require the MFT_RECORD_IS_VIEW_INDEX flag for the
> $Reparse and $ObjId system files, and reject keys that do not cover the
> file_name_length of the file name attribute in ntfs_collate_file_name().
> Pass the real attribute value length when updating file names in
> ntfs_inode_sync_filename().
>
> It is still possible for a crafted $Reparse or $ObjId inode with an
> unnamed $DATA attribute to skip the view index validation when it is
> loaded.  Reject such inodes when opening the view index, validate the
> index root and entries and their collation rule in ntfs_index_lookup()
> and ntfs_read_locked_index_inode(), and reject unsupported index block
> sizes before using them.
>
> Fixes: af0db57d4293 ("ntfs: update inode operations")
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
Applied it with Baolin's tag to #ntfs-next.
Thanks!
