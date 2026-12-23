Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032746;
	b=sYQy/SBSMruXJK58uq/5Z22xvXQMZACwAB2DJL0eWm5rb/N4kbkJaTOO9SerWmgo3JzR
	 mLEp8ZVmzZZ1o/2+Mjbrrw46SrvuYhhEw1E1RMc/FhM4eUSl//+ZZF74DM9T5XHRpSg8Y
	 KgoFUuEqnJyKnqotJ8A0EWcl28ze5Fy+OK078oqD+6TCgr5kK2q29fEXcQASw2cEO/knp
	 Ic+9eHIUSDvV3dyuv3JQaMqqjUOPNVQEJ8UGmA2If4eQTZz1PevR0w0hraVvrix8K0TDM
	 KZMVK7VGyHpRCCmIDWGZnnQxWUIgVUPL2X9vA8r95eFj2vCTbKeEyrP5v5YBctc3GVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=cZeLuR/WGtAIN1ChXSnl9NOUyTRC/V2TV+LGkBsskBs=;
	b=R6Cclta/uuJdDwK6kX2nwxs4PtnLCUygM3DK8bEmm1bomV/5NxwmlWHHP7XM/8Eb6eFs
	 48XPoqYcx/t+KwLt+CcXXLF9SEE3+unnZhoFKKyRj5Z0hBMGdEWd/5uIKxnCHLfytZzaM
	 2+hSESuoHGHRpL69695oqVdOQwFWQcRNtMU8x1DzBQ676/aFOuR5RHMxJa51PSMMjt/R7
	 Lz5AUAbZzqh2nJQJxVY1kl6AmUWFJVqjNng56dmf5Y4sGVIH1qOL6jIyMwvKLJKsz8qDi
	 RtqXFN27o92Q47JraquL/0wgU0Lrkm8ZxyMtSuI/j6TWJEOmsyXGiIjxJtGemVMD6eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rMbKphG4;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F404D606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 13:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F404D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rMbKphG4
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so15106745e9.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 05:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1798032743; x=1798637543; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cZeLuR/WGtAIN1ChXSnl9NOUyTRC/V2TV+LGkBsskBs=;
        b=rMbKphG4ZoR+bmuqBbDReHCJSax54eQpZqRkjKehwQ59IaQ6BsyImQEKefHG1lQ+0I
         L2L+Q5rF7oKiRQ1r/hvp/UUNboO/rQW/QxSCjmdsxPJq5524IwPBZXamTqp5zrkwNPbS
         ahuJ8XdlIlqcfCsDao8oK7j2GzATZhEjgVo6Fw33tp0bjNE6Vasxtj+G/TjJEtuMzunj
         DUeyL8IzVm3SE2Z9J+Yl7/KNTigaTOOJ140MlZpywCcKCqkk4IUgp3y6+2/TGOQ6Skzr
         gosPaGH8oJy846ExC2/MxfHSTYla5eBrxcGQ3Vitp/3XbxAEfI337UgDom8B8GR+ngA9
         U1fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032743; x=1798637543;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZeLuR/WGtAIN1ChXSnl9NOUyTRC/V2TV+LGkBsskBs=;
        b=zIijOQRzVXe+p0kCtBI63rSVhmGG5HChL4POOIurwW3w+VtD6xMtB+CRxtokqQmz6w
         wegavppOW+f8/EymuVB9mHHwlF/BeVvbyv5Gs45u0HXt6sLr7LC7ShTTTZb8LfJj2d+/
         JB0y3PtF6dG987+aV9j4/QIaHaLnL14NRZXAuU8wYSmI0vNtNtItCMD1h3JSI/2EhlBG
         MdiEKAgE4kWrDApSdjyAXxqm1Gi8gD0Oa1c5NiTgYnPTXGGJ9X2HvDE/1ZC05oHtQMDr
         vaMT0m/qVsSACpgbx6+e8NBkTX7wX74GzKpdcDP97Nghiw/CVa5zML3A/oglLGEw07+v
         sFQQ==
X-Forwarded-Encrypted: i=1; AL+hErFHePmNbYiT4QfnpnRedEQKWVBnNjN1Dqbv8IdCHYHeqpNQOnJ/j492vzypnGFQdgk40osm19b6vicB9TV7@vger.kernel.org
X-Gm-Message-State: AB4q+uFUNSW+efqympF+aHU1XsFGHGuY457uDv3qBV7x4DFzcHGBUhrS
	Jrw26s6k2Khxs+Kv52Gvs/8I8MFVPcC4h3LaiNJ1cTyemLprY5pWi31R3/PkGC7dB2cV
X-Gm-Gg: AZFdTZd/ghwWzTe2js81K83KQjnvnS80VmsUVlKjWWH8fsb7gSbVCwkmVBex5x5578h
	BVF1cvDI97U/ncUAQJnwIzrOdpdkx3l7lZeykmpBCH0IQdox64iynIVOclND05own3NGhC46i+j
	BDfo1nIpVME71dDn0wrVvDbi/E07cQ/9kiMA294opu9re4DT3OkEDjFociaRCrjPK9pWYDeflPk
	ASW8Hjn8e9K2ExdThRBxyu/ejKVoP5bD+jKx8btT4/TQiUlPTX6nW8b9nHcTVcDsn9r+Ym0bZbx
	rnWJ0kYsnuKHUpb28a/XGjF0DMCbSp8RdbUvn97/BqlrqZsM6sz05jTxnxkaxcxnlybuCYlPUvZ
	YE3L6cpSzhhJrxlMK+z904Cl2+UCt/pagDSu+TfZIvz0PKFFa9blYXhtzNapSkBK39oUxa9CvUm
	Om1mC8qb/sYiJo8qRtNvkPPB46Cn7LpJwrEs8SmvE4TZU4HcsNZBMbPggVy9LMpnNuMCLW3z6hD
	ertcUcP0LRextdwxYCY4NmDuOiq2W5iCGc5AAZlVY5nmmyKp7aUKtf86ykpn4+5uJMz+rEcZiXB
	VOJZI5w3yp5ARwmQ+DCOtRvpsBBGAV/IozrTQe39UhkrXZO/SHJMm0xwvaZnryrR0VdJ3y2bJjF
	7GWYpBtIY+ultRWiGZfUzu3bSe+3dzZ1G/+otaYR/jeHBvIb2QfpBBC9LyjbbHcoMFkSw0eUL45
	8Vtg==
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr107526025e9.24.1798032742512;
        Wed, 23 Dec 2026 05:32:22 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:93eb:9a9e:51c8:7407? (p200300cf57139e0093eb9a9e51c87407.dip0.t-ipconnect.de. [2003:cf:5713:9e00:93eb:9a9e:51c8:7407])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm269744175e9.3.2026.12.23.05.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:32:22 -0800 (PST)
Message-ID: <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid
 namespace
From: Alexander Mikhalitsyn <alex@amutable.com>
To: soovwv <soovwv@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn
	 <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 23 Dec 2026 14:32:20 +0100
In-Reply-To: <20261222145312.54636-1-soovwv@gmail.com>
References: <20261222145312.54636-1-soovwv@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi soovwv,

On Tue, 2026-12-22 at 23:53 +0900, soovwv wrote:
> pidfds can cross pid namespace boundaries: a task can obtain one for
> a
> process outside of its own pid namespace hierarchy through
> SO_PASSPIDFD
> or SO_PEERPIDFD, via SCM_RIGHTS, or through file descriptor
> inheritance.

yes, and this is totally fine. fds are the way to delegate permissions
in Linux (see ->f_cred as an example).

>=20
> Commit ee8323fdc827 ("pidfd: restrict task access ioctls to the
> caller's
> pid namespace") made the pidfs namespace ioctls fail with -EREMOTE
> unless the target is visible in the caller's active pid namespace,
> and
> commit 0a5864ad213c ("pidfd: restrict pidfd_getfd() to the caller's
> pid
> namespace") did the same for pidfd_getfd(), following the rule that
> operations which hand out resources of the target require this [1].
>=20
> setns() with a pidfd attaches the caller to the target's namespaces.
> validate_nsset() only performs the ptrace access check, which does
> not
> take the pid namespace relationship between the caller and the target
> into account. For a pidfd whose target is not visible to the caller,
> PIDFD_GET_USER_NAMESPACE, PIDFD_GET_MNT_NAMESPACE and
> PIDFD_GET_NET_NAMESPACE fail with -EREMOTE, while setns() on the same
> pidfd with CLONE_NEWUSER | CLONE_NEWNS | CLONE_NEWNET succeeds.
>=20
> The pidfd_getfd() submission noted that setns() accepts such pidfds
> and
> left it alone because it requires CAP_SYS_ADMIN over the namespaces
> being joined [2]. That requirement is met without any capability in
> the
> caller's own user namespace when the target is in a user namespace
> that is owned by the caller's uid and is a child of the caller's user
> namespace: CLONE_NEWUSER is installed first and the remaining
> namespaces are checked against the new credentials.

yes, and this is correct. If caller is an owner of a user namespace
then it has full capabilities in that userns. See:
https://github.com/torvalds/linux/blob/204d9a62039b78714199e4e77b03d07618af=
1f3e/security/commoncap.c#L95

>=20
> Apply the same rule to setns() and fail with -EREMOTE unless the
> target
> is visible in the caller's active pid namespace. Callers in ancestor
> pid
> namespaces are unaffected. As the check is done before the task
> lookup,
> a reaped target outside of the caller's hierarchy answers -EREMOTE
> instead of -ESRCH.
>=20
> I led this work and used an AI coding assistant as a tool, including
> for
> the patch and this changelog.
>=20
> The problem was reproduced in a QEMU guest on c912c0c963de, and the
> fix
> was tested there. Of the 39 pidfd, namespaces, pid_namespace and
> filesystems/empty_mntns selftests, 38 pass both with and without this
> change. clone3_empty_mntns_test fails the same subtest on both
> kernels.
>=20
> Link:
> https://lore.kernel.org/all/20260925-gewischt-auftrag-tierzucht-c153cb3f9=
f74@brauner/
> =C2=A0[1]
> Link:
> https://lore.kernel.org/all/20261117152332.1221-1-arpe1618@gmail.com/
> =C2=A0[2]
> Fixes: 303cc571d107 ("nsproxy: attach to namespaces via pidfds")
> Cc: stable@vger.kernel.org
> Signed-off-by: soovwv <soovwv@gmail.com>
> ---
>=20
> Notes:
> =C2=A0=C2=A0=C2=A0 -EREMOTE is a new error for setns(). The check is done=
 before the
> task
> =C2=A0=C2=A0=C2=A0 lookup and before the ptrace access check.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 On whether this should rather follow procfs: in the te=
st the
> caller has
> =C2=A0=C2=A0=C2=A0 its own procfs instance for its pid namespace, so /pro=
c/<pid>/ns/
> of the
> =C2=A0=C2=A0=C2=A0 target is not reachable for it either.
> =C2=A0=C2=A0=C2=A0=20
> =C2=A0=C2=A0=C2=A0 A reproducer goes to the maintainers separately.
>=20
> =C2=A0kernel/nsproxy.c | 3 +++
> =C2=A01 file changed, 3 insertions(+)
>=20
> diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
> index 2dcf105..0c17b87 100644
> --- a/kernel/nsproxy.c
> +++ b/kernel/nsproxy.c
> @@ -410,6 +410,9 @@ static int validate_nsset(struct nsset *nsset,
> struct pid *pid)
> =C2=A0	struct nsproxy *nsp;
> =C2=A0	struct task_struct *tsk;
> =C2=A0
> +	if (!pid_in_current_pidns(pid))
> +		return -EREMOTE;
> +

Don't you think that you can break many things that way? Imagine
somebody privileged but sitting in non-initial pid namespace and
holding nsfd fd. With your change it is now blocked.

Again. Having an fd means having privileges associated with it.

Please, don't do this.

Kind regards,
Alex

> =C2=A0	/* Take a "snapshot" of the target task's namespaces. */
> =C2=A0	rcu_read_lock();
> =C2=A0	tsk =3D pid_task(pid, PIDTYPE_PID);
