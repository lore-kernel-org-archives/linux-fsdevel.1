Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566711;
	b=DI7NUtjLOtdoICFTkl0dv6OHmATVaErlvzTHewTY5fOOM6+S+JTWh3mxd5XCAjd0FpUt
	 iUe+sIGdBLnDDMV3SpNWiEL7xzpHniYdEVgW+8Heqzax+ImFoRJ4vFw6a4pzXSnWemZ3k
	 idGlDmSR/2JqnLktkFcBaaqqBDyorCfQp7jhIJRcsYsRLHMaX+WUcFiHvdP9U6yvlqXxn
	 5qZ25Ur43SBRFBSbYgb5aursZ65JXn+v9ES45viLMuNoZPcN6bYYReoyrg3r+7fD76yp6
	 IuCOOETAbx3rcj/pitgQjoF91YPH2hG+P15xDgmn40Kh7d76Y5LlcBd46w3um/lEQjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=1Hs+cstTuqu4jGFOuczoC6oR8Ddz+AjV/ckEJP1K1SA=;
	b=0CmCf0vrNUaUR280dbouLd3MksZmz2QdzvePfMn+Dlg79t63qhibK4gb+KrBQzpvVeNZ
	 qn0TpEVROYlUvAlaZNrw7ppwHVUz3SVlo/YHZLoPn6I5aLJI2KIl6nBZVOyWDlPxbcw7X
	 NR0sYwIa5p6GIJDQ5lGroj114RvdSyiyLGz6R/JKIBmL40DVhxEkwbK5JAXcU7D3Md9mf
	 7jIUfX3GGucKTYWrwXypXL+rr5RMYyIhdn2cVu9toYwledOXheg3CfVXomIGEnvXCevIv
	 EPUebDrphjHZmQH+w/gBgB0ISFMnTVqgyRjbp8oX2vicABHFc6FhoqJyPcgI2p8UwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+OQ61kh;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DCC606A322
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 14:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05DCC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+OQ61kh
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15807345e9.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 06:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566709; x=1797171509; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Hs+cstTuqu4jGFOuczoC6oR8Ddz+AjV/ckEJP1K1SA=;
        b=W+OQ61khuMWqVc5jKMY1ZRuVzxiQx1HuJJh4/K8OVk5zMYwfIQ8soIqwLKWMHZzi2z
         o55q7IS2ScbnGieH11q8+ydBp30nym3gLOiIXe1IGjZFZBpHkWWlHzeblegc1riQKrCC
         Jq13osuze3UnxBwAOE7WwBO0/NwcH2fSx5hNu0VOqfNIsQOsY31icPCeNTljwyOlxfT9
         tN5yUbqsxaJNz0hapF9U5o/QMpEiFKCtkru5WZksTyvgiTXE4wJMBsqFm4PKJ2Wk1AOm
         5Q9EZJygPw4C49tsZKmup85TEyQfJr49pG4gZ33XCYAhGdZRkLsWptY9qcDLxMGjFpwq
         ggBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566709; x=1797171509;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1Hs+cstTuqu4jGFOuczoC6oR8Ddz+AjV/ckEJP1K1SA=;
        b=jNzmYkN+xORNzVpf/j/bzTpiv2sbueNYMkRRsBABuGIsGl9/29qS7bqhrFB56NN7v0
         MoHJYW8KS/qp0RMyI+Hwnw8IDj83Q+3U7BOodrhThgQGrP1XZE/AFnXM6hs/UJ1gUU7T
         cNIpHuHRCeXfj59LXi5oToqa70t9QOp0qvX9UTi5widKhrt9P33F1oKvJi7uZKYp3Caw
         U1xuu+9igF2fzNWB6E6BzMtf9VPbbNRFplDhRAIH5jEu3ygw1trRxrelT7c2V4G+Sz3q
         fpNt8N5ytfsHxS2N4uH0wJ3fvmMYMydfpqlHIzGRADhw1i42nh33tpZH41gVAIn4rGhQ
         GuqA==
X-Forwarded-Encrypted: i=1; AL+hErHqkRZp9/afyuWV2R/ok7iBljH0kUZSi3T2M+Rge7uUiNwK5XSZNtPNHp46waYc3I29hgTqcgkRj6rpTx73@vger.kernel.org
X-Gm-Message-State: APuU4Z/MB4QGXqk+m+7N0Osxo8pz7I0883PncZE5XJWrxk+b0TeJRXOK
	X92QMKbGCW2FULFQ0hotX89oJWgBcyT5gaNnELclGEsQBYW20Aqhptvz
X-Gm-Gg: AZFdTZfTb2oXeFRqMzXBYXZKtq20XG9uOwZrXaRIT92TGhKTnKUSfnF/BfeGT+zJQWF
	9eOeox/FmxnGpPOU4Eosh6RYQeEd+iDcqHWJ0rmQX98rA+CtQu+AGKQf2FMdFk4bpHEuDfiWL2f
	aU7YPZNL1OGmg1A7cuvQ0j4i0C0PY4NKGxtnKq4CqhhQyyrcvwkI4KG19B3mssx1o0A773ql29T
	DhiczIippkPOxtdIRRB4MTOxzzPsG+M2x5XPKm0cYGuv6hCfFPbp8ZGsWkBMeAXQ0gsg3++HFby
	CGJP9k4FDIDkzhDORrre/VSMJ6ZKlrPLY8hI//+hQYcLDlDBAtG3P57XCNSb0b3ENlNmCPtBXE9
	XGC0o2mhAJKcB3RgF78XIpyzdm/nJak1iWSu5UrY1ws9QDhfKC0XK5Pg8lhYmHQyifVapJw3ApG
	voXAsbOk2jX9y0lMw7lJk4R9Y83uyXAUsxlTJO7YngojnBEJrdysIHicetFKh7FpVAg2usIwVXc
	Fxn87wdD4CfIoDOvZTpPC9DecO74wzPhgxjpmXstJuejqx8jlxbyZN9HZPZSW+K7LfUeagX9NZ2
	NYi8dBF/nGopT/xxcTVXAaASY4E=
X-Received: by 2002:a05:600c:e551:b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bbfb24c6dcmr20233615e9.11.1796566709354;
        Sun, 06 Dec 2026 06:18:29 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1714d53sm89729635e9.1.2026.12.06.06.18.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 06:18:28 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=4be41995a1213b3197a1af467d08c042df15411fbb988756c653c77497ee;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 15:18:26 +0100
Message-Id: <DNDPQV97FOG7.P4FYT2OKHQYQ@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the
 fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
In-Reply-To: <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>

--4be41995a1213b3197a1af467d08c042df15411fbb988756c653c77497ee
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 3:01 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> This is a follow up patch series stemmed from [1] and [2], splitting the
>> _mask change for the fileattr API into its own separate patch series.
>>
>> The series extends the fileattr API with xflags masks by introducing:
>> - fa_xflags_{rw,ro}_mask fields to struct file_attr
>> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_ma=
sks
>>   selectors to struct file_kattr
>> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>>
>> These masks have the following semantics:
>> - rw_mask:
>>   * for filesystems: advertise which xflags they support changing
>>   * for userspace: specify which xflags it wants to modify
>> - ro_mask:
>>   * for filesystems: advertise which xflags they support only reading
>>   * for userspace: ignored
>>
>> This allows userspace to not have to do a RMW cycle when using the
>> file_[gs]etattr() syscalls, avoiding possible race conditions and
>> simplifying their usage.
>>
>> The series also introduces the missing FS_XFLAG_PROJID flag so that
>> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
>> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
>> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
>> any new xflag (like the one proposed in [2]).
>>
>> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
>> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
>> converted to the new mask API as an example. Old programs will also get
>> these new flags, which should be fine since xflags were made to be
>> expandable.
>>
>> Documentation/filesystems/fileattr.rst explains how this API can be used
>> by both userspace and filesystems along with the various semantics (it
>> doesn't go into *too much* detail though, since that would mean writing
>> the code itself). The rendered page can be found at [4].
>>
>> Please also check the specific patch comments.
>>
>> The series has been tested with custom xfstests [3] (generic/816-835,
>> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
>> quotas and extent size hints), Btrfs, and F2FS.
>> Note: these tests were written by gemini and not manually checked,
>> before sending them upstream (if needed) I'll have to review/rewrite
>> them manually.
>
> v5 has "conditional RVB" from me on all the patches.
>
> Good job!

Thanks!

> I think that for v6 it would be good to upgrade this statement and take
> responsibility for the correctness of the test coverage.
>
> Fully reviewed, fully tested series is a good candidate for merging.
>
> But also an invitation for more reviewers that arrive late to the party ;=
)

Yes, I can do that.=20

>>
>> IMPORTANT NOTE: there are quite a few bugs with overlayfs
>> (generic/832-835 above) when using a masks filesystem, I haven't
>> investigated them deeply yet since I would first need to understand a
>> lot more how overlayfs works, but the robot's report is in [5].
>>
>
> This comment is (hopefully) stale?

As far as I understand (aka the bot tells me), for the bugs reported in
https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs:

Bug 1, 2, 4 and 5 reverse direction are fixed.
But 3 and 5 forward direction are still present.
("only the mixed-layer copy-up edge case generic/835 remains until
overlayfs gets full mask support.")

Bug 3 should touch only ovl code, while 5 needs some VFS part too:
"So fixing Bug 5 requires a small VFS hook/flag (so stacked filesystems
defer mask conversion/validation to inner vfs_fileattr_set() after
copy-up) alongside the overlayfs changes."

> Thanks,
> Amir.
>
>> To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
>> antigravity-cli to audit the code, find edge-cases, propose possible
>> fixes, develop and run the tests above and help with
>> comments/language/style.
>
> Thank you for disclosing that.
>
> On a personal note, since it's hard for people reading that to know,
> I would like to say that your work on this series has been an example
> of good use of AI tools, with plenty of supervision and personal judgemen=
t.
>
> For fairness, in my review of this series I used AI tools to help me find=
 bugs,
> check bistability and suggest code and wording for some of my comments.
>
> Thanks,
> Amir.

Thanks,
koraynilay

--4be41995a1213b3197a1af467d08c042df15411fbb988756c653c77497ee
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxVusgAKCRDmj22qf5IG
XI1VAP4iAgTL9fP/5sVBAAYRxIL0vYJIHSSVz5sCXJ8fq7QIvAD/WXD56ZWaBCQI
Of7gew7EDzHEgc/a6Y0oEa+SDMCSJQM=
=sY1v
-----END PGP SIGNATURE-----

--4be41995a1213b3197a1af467d08c042df15411fbb988756c653c77497ee--
