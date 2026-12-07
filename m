Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659262;
	b=PnCxiAe6WEaQJy+FyfaP3RJgHgbS7W6moyC0FAFJlNN3WY0XSiCMlHLDcif9SeAN7Seo
	 Ckw7FEtJ4f8TnKX21WL5C7/7F/buekO4y+aHjtaHt9yHzBI6Xo8de7hnSF/fCAVLiZAAY
	 l/3nCg5Ff9XY11odumhyXGgTdZ4vmyShjryoFoJTKgCk8sLsnfjw18z6DbdL7FP1FurZe
	 wefDDtyKEWuVROJr2zyFTn7dQmkTkRGO2PbFmNQSkIYgNvlA0Lsu1yWy8BoycI+OYJl7P
	 mgSOyLG8YjNNsQwu0jrT/tQxmcKAXszFtR2yrlAbWrk2OQPLJonGUhh19efVgHwYIPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659262;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=aOuGWfyKSTJGYlYtzu2qaRExxrQuL1oKyv4LunoUiuw=;
	b=S1/8rYO+b2sfP6o//VUytcbvfjmNeyEsIpTTiR6JRP9c2XW2Pfvwje0bga3kOxm8imM0
	 Nfz3nf025E5KTD6NTD9bZjhr8BKo2VH/VnqupB5sALDBVs1/dlQSEZRxjo1HyRFqPa3XM
	 OhIziAuS+6XrRDmZmonAw8Al1w2IpEkSL8VF9i6z4vnad/NTI9V/SJSHnb7FHtFzG1Zgq
	 n3FLtjNsZrb/kyyB6EYKm01308BRXBml8yNniUudeabEj6EDdzWm5Gz22L2HsAmQia43f
	 43Hgt/YRH7jgcINtJRlVITn9LT/U/ccjVdoyyqeAGUebHFm7Lig5WA+k+K2Zrz1+q0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2bR+4+m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E052606A31D;
	Mon,  7 Dec 2026 16:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2bR+4+m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2183C1F00936;
	Mon,  7 Dec 2026 16:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659261;
	bh=aOuGWfyKSTJGYlYtzu2qaRExxrQuL1oKyv4LunoUiuw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A2bR+4+mstGrDOmJRnH8NhEs5LbLQwWgDdz3H8Yp+HzgmtY5GfI1QiQ3uIFLzXH9h
	 LYWMAeQtOVli9M9GD6BenzCWAQ03cJ49J0lXVTeirTqxnLQDhWAp9Cu8y//uSzr0Qi
	 h8A7MhfKqheQlXPUaDd6Xm6JGHtnz/vYX8/9ea/KIoj5BOXhfzcZyyti+TiXwbCMFh
	 2DGCAyU7wITeDfJFWI9gXWFxDCqfF1dKO2yq2b1ZVzAU5SfPlZeAwb54g+Wv3keYsq
	 5xd0JEShxPtSqw6MJaocz+/0DCB4/zY4pRpjAUgFu8fmVtcLB1IpENcyOrifyRNlp2
	 QsonCgqsScGdg==
Message-ID: <37020bc36d609f30245bce98ffb429ad48417555.camel@kernel.org>
Subject: Re: [PATCH 1/3] fuse: allow to refuse mounts from user namespaces
From: Jeff Layton <jlayton@kernel.org>
To: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org
Cc: adrianvovk@gmail.com, Chris Mason <mason@kernel.org>, Josef Bacik	
 <josef@toxicpanda.com>, Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi
	 <miklos@szeredi.hu>, linux-doc@vger.kernel.org, fuse-devel@lists.linux.dev
Date: Mon, 07 Dec 2026 11:00:59 -0500
In-Reply-To: <20261207-work-fuse-userns_sysctl-v1-1-80c8613af5f9@kernel.org>
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
	 <20261207-work-fuse-userns_sysctl-v1-1-80c8613af5f9@kernel.org>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 11:17 +0100, Christian Brauner wrote:
> Since commit 4ad769f3c346 ("fuse: Allow fully unprivileged mounts") fuse
> can be mounted by anyone who is able to create a user and mount
> namespace. So any user can run a fuse server and any user can make a
> task that touches one of the server's files wait for as long as the
> server likes. The server simply never answers.
>=20
> That's not news. It's the reason fs.fuse.max_request_timeout exists.
> But that timeout applies to every fuse server on the system, including
> the ones that are slow for good reasons, and it defaults to 0.
>=20
> It is also the same primitive userfaultfd hands out: stop the kernel at
> a point of the caller's choosing for as long as the caller wants. For
> userfaultfd we grew vm.unprivileged_userfaultfd and later a user-mode
> only setting exactly because of that (cf. commit cefdca0a86be
> ("userfaultfd/sysctl: add vm.unprivileged_userfaultfd") and commit
> 37cd0575b851 ("userfaultfd: add UFFD_USER_MODE_ONLY")). The latter
> already calls fuse "similar to userfaultfd in this respect". With
> userfaultfd locked down, fuse in a user namespace is what's left (cf.
> [1]). And we keep fixing locks that are held across user copies one at
> a time because of it. Both commit a3fdd924d88c ("net/smc: fix
> sleep-inside-lock in __smc_setsockopt() causing local DoS") and commit
> 43c973a0887d ("can: raw, isotp: copy socket options outside of
> lock_sock()") name fuse-backed memory. There's no knob for fuse.
>=20
> It also doesn't stay contained to the user that mounted it. Files on
> such a mount can be sent to other processes, system services included,
> over SCM_RIGHTS. Closing such a file calls into the fuse server and the
> receiver waits until the server replies. So a service gets stuck the
> moment it tries to get rid of a file it never asked for. systemd's
> security tracker is currently getting
> flooded with reports involving fuse file descriptors and systemd is
> asking for ways to stop them from being sent in the first place
> (cf. [2]).
>=20
> So add fs.fuse.userns_mounts_disabled. It has three states:
>=20
> 0: Mounting fuse from a non-initial user namespace is allowed. That's
>    the current behavior and it stays the default.
>=20
> 1: Mounting fuse from a non-initial user namespace is refused. The
>    admin can switch back to 0.
>=20
> 2: Same as 1 but the setting is locked. Every write that would change
>    it fails with EPERM until reboot. That's the same idea as
>    kernel.modules_disabled or kernel.yama.ptrace_scope=3D3 and it's meant
>    for admins who want to make sure it can't be turned back on later.
>=20
> Root in the initial user namespace is unaffected and so is
> fusermount3. It mounts from the initial user namespace. Existing mounts
> and connections are left alone. Only new mounts are refused and they
> fail with EPERM. virtiofs and fuseblk can't be mounted from a user
> namespace to begin with. FUSE_DEV_IOC_CLONE and fuse submounts only
> ever act on an existing connection.
>=20
> cuse is covered by the same switch. Opening /dev/cuse starts a server
> for a character device just like a fuse mount starts one for a
> filesystem. So with 1 or 2 opening /dev/cuse from a non-initial user
> namespace fails with EPERM as well. /dev/cuse is usually only
> accessible by root so this only matters when a container manager hands
> it to a container.
>=20
> Writing the sysctl requires CAP_SYS_ADMIN in the initial user
> namespace. Writes are serialized so a concurrent write can't undo the
> lock.
>=20
> [1]: https://googleprojectzero.blogspot.com/2021/10/how-simple-linux-kern=
el-memory.html
> [2]: https://lore.kernel.org/r/CAMw=3DZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyU=
Jase6Ktqjhw@mail.gmail.com
>=20
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  Documentation/admin-guide/sysctl/fs.rst | 19 +++++++++++++++
>  fs/fuse/cuse.c                          |  6 ++++-
>  fs/fuse/fuse_i.h                        | 12 ++++++++++
>  fs/fuse/inode.c                         | 17 +++++++++++++-
>  fs/fuse/sysctl.c                        | 41 +++++++++++++++++++++++++++=
++++++
>  5 files changed, 93 insertions(+), 2 deletions(-)
>=20
> diff --git a/Documentation/admin-guide/sysctl/fs.rst b/Documentation/admi=
n-guide/sysctl/fs.rst
> index 9b7f65c3efd8..014191aa5ad6 100644
> --- a/Documentation/admin-guide/sysctl/fs.rst
> +++ b/Documentation/admin-guide/sysctl/fs.rst
> @@ -372,3 +372,22 @@ the set timeout elapses, then the connection to the =
fuse server will be aborted.
>  Please note that the timeouts are not 100% precise (eg you may set 60 se=
conds but
>  the timeout may kick in after 70 seconds). The upper margin of error for=
 the
>  timeout is roughly FUSE_TIMEOUT_TIMER_FREQ seconds.
> +
> +``/proc/sys/fs/fuse/userns_mounts_disabled`` controls whether fuse can b=
e
> +mounted from a non-initial user namespace. That is how users without
> +``CAP_SYS_ADMIN`` in the initial user namespace mount fuse without
> +``fusermount3``: they create a user and mount namespace first. The same
> +setting decides whether a cuse server can be started by opening
> +``/dev/cuse`` from a non-initial user namespace. Mounts made from the
> +initial user namespace are not affected, including the ones made by
> +``fusermount3``. Existing mounts and connections are not affected either=
.
> +Only new mounts and new cuse servers are refused, and they fail with
> +``EPERM``. Writing to it requires ``CAP_SYS_ADMIN`` in the initial user
> +namespace.
> +
> +=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +0 fuse mounts from non-initial user namespaces are allowed (default)
> +1 fuse mounts from non-initial user namespaces are refused
> +2 fuse mounts from non-initial user namespaces are refused and every
> +  write that changes the value fails until reboot
> +=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> diff --git a/fs/fuse/cuse.c b/fs/fuse/cuse.c
> index 2538db153991..feb946d05f60 100644
> --- a/fs/fuse/cuse.c
> +++ b/fs/fuse/cuse.c
> @@ -506,9 +506,13 @@ static int cuse_channel_open(struct inode *inode, st=
ruct file *file)
>  {
>  	struct fuse_dev *fud;
>  	struct cuse_conn *cc;
> -	struct fuse_chan *fch __free(fuse_chan_free) =3D fuse_dev_chan_new();
> +	struct fuse_chan *fch __free(fuse_chan_free) =3D NULL;
>  	int rc;
> =20
> +	if (fuse_userns_refused(file->f_cred->user_ns))
> +		return -EPERM;
> +
> +	fch =3D fuse_dev_chan_new();
>  	if (!fch)
>  		return -ENOMEM;
> =20
> diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
> index e0992fcbcc55..baa13211e378 100644
> --- a/fs/fuse/fuse_i.h
> +++ b/fs/fuse/fuse_i.h
> @@ -60,6 +60,18 @@ extern unsigned inval_wq __read_mostly;
>  /** Maximum of max_pages received in init_out */
>  extern unsigned int fuse_max_pages_limit;
> =20
> +/** States of fs.fuse.userns_mounts_disabled */
> +enum fuse_userns_mounts {
> +	FUSE_USERNS_MOUNTS_ALLOWED	=3D 0,
> +	FUSE_USERNS_MOUNTS_REFUSED	=3D 1,
> +	FUSE_USERNS_MOUNTS_LOCKED	=3D 2,
> +};
> +
> +/** Refuse mounts from non-initial user namespaces, enum fuse_userns_mou=
nts */
> +extern unsigned int fuse_userns_mounts_disabled;
> +
> +bool fuse_userns_refused(struct user_namespace *user_ns);
> +
>  /** List of active connections */
>  extern struct list_head fuse_conn_list;
> =20
> diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
> index af6d9e0af190..74ca0c249512 100644
> --- a/fs/fuse/inode.c
> +++ b/fs/fuse/inode.c
> @@ -35,6 +35,7 @@ DEFINE_MUTEX(fuse_mutex);
> =20
>  static int set_global_limit(const char *val, const struct kernel_param *=
kp);
> =20
> +unsigned int fuse_userns_mounts_disabled =3D FUSE_USERNS_MOUNTS_ALLOWED;
>  unsigned int fuse_max_pages_limit =3D 256;
>  /* default is no timeout */
> =20
> @@ -1907,6 +1908,14 @@ static int fuse_fill_super(struct super_block *sb,=
 struct fs_context *fsc)
>  	return fuse_send_init(fm);
>  }
> =20
> +/* See fs.fuse.userns_mounts_disabled. */
> +bool fuse_userns_refused(struct user_namespace *user_ns)
> +{
> +	return user_ns !=3D &init_user_ns &&
> +	       READ_ONCE(fuse_userns_mounts_disabled) !=3D FUSE_USERNS_MOUNTS_A=
LLOWED;
> +}
> +EXPORT_SYMBOL_GPL(fuse_userns_refused);
> +
^^^
AFAICT, this means that no one (even "real" root in the initns) will be
able to mount in user namespaces. That seems a bit too restrictive. We
might want to allow some mechanism for privileged daemons to still do
these mounts.


Also, side note: as=C2=A0soon as admins start turning this ability off,
users will be asking how to mount the filesystems that they need. I
think we need to consider a proper alternative for this -- possibly
some privileged userland daemon that fusermount can ask to do this.

>  /*
>   * This is the path where user supplied an already initialized fuse dev.=
  In
>   * this case never create a new super if the old one is gone.
> @@ -1927,9 +1936,15 @@ static int fuse_get_tree(struct fs_context *fsc)
>  	struct fuse_conn *fc;
>  	struct fuse_mount *fm;
>  	struct super_block *sb;
> -	struct fuse_chan *fch __free(fuse_chan_free) =3D fuse_dev_chan_new();
> +	struct fuse_chan *fch __free(fuse_chan_free) =3D NULL;
>  	int err;
> =20
> +	if (fuse_userns_refused(fsc->user_ns)) {
> +		errorfc(fsc, "Mounting from non-initial user namespace is disabled");
> +		return -EPERM;
> +	}
> +
> +	fch =3D fuse_dev_chan_new();
>  	if (!fch)
>  		return -ENOMEM;
> =20
> diff --git a/fs/fuse/sysctl.c b/fs/fuse/sysctl.c
> index 74eca5ce9a2c..b3340567f517 100644
> --- a/fs/fuse/sysctl.c
> +++ b/fs/fuse/sysctl.c
> @@ -4,6 +4,8 @@
>   *
>   * Sysctl interface to fuse parameters
>   */
> +#include <linux/capability.h>
> +#include <linux/mutex.h>
>  #include <linux/sysctl.h>
> =20
>  #include "sysctl.h"
> @@ -20,6 +22,36 @@ static unsigned int sysctl_fuse_max_pages_limit =3D 65=
535;
>   */
>  static unsigned int sysctl_fuse_req_timeout_limit =3D 65535;
> =20
> +static unsigned int sysctl_fuse_userns_mounts_allowed =3D FUSE_USERNS_MO=
UNTS_ALLOWED;
> +static unsigned int sysctl_fuse_userns_mounts_locked =3D FUSE_USERNS_MOU=
NTS_LOCKED;
> +static DEFINE_MUTEX(fuse_userns_mounts_mutex);
> +
> +static int fuse_userns_mounts_handler(const struct ctl_table *table, int=
 write,
> +				      void *buffer, size_t *lenp, loff_t *ppos)
> +{
> +	struct ctl_table tmp =3D *table;
> +	unsigned int val;
> +	int ret;
> +
> +	if (write && !capable(CAP_SYS_ADMIN))
> +		return -EPERM;
> +
> +	guard(mutex)(&fuse_userns_mounts_mutex);
> +
> +	val =3D fuse_userns_mounts_disabled;
> +	tmp.data =3D &val;
> +	ret =3D proc_douintvec_minmax(&tmp, write, buffer, lenp, ppos);
> +	if (ret || !write)
> +		return ret;
> +
> +	if (fuse_userns_mounts_disabled =3D=3D FUSE_USERNS_MOUNTS_LOCKED &&
> +	    val !=3D FUSE_USERNS_MOUNTS_LOCKED)
> +		return -EPERM;
> +
> +	WRITE_ONCE(fuse_userns_mounts_disabled, val);
> +	return 0;
> +}
> +
>  static const struct ctl_table fuse_sysctl_table[] =3D {
>  	{
>  		.procname	=3D "max_pages_limit",
> @@ -48,6 +80,15 @@ static const struct ctl_table fuse_sysctl_table[] =3D =
{
>  		.extra1		=3D SYSCTL_ZERO,
>  		.extra2		=3D &sysctl_fuse_req_timeout_limit,
>  	},
> +	{
> +		.procname	=3D "userns_mounts_disabled",
> +		.data		=3D &fuse_userns_mounts_disabled,
> +		.maxlen		=3D sizeof(fuse_userns_mounts_disabled),
> +		.mode		=3D 0644,
> +		.proc_handler	=3D fuse_userns_mounts_handler,
> +		.extra1		=3D &sysctl_fuse_userns_mounts_allowed,
> +		.extra2		=3D &sysctl_fuse_userns_mounts_locked,
> +	},
>  };
> =20
>  int fuse_sysctl_register(void)

--=20
Jeff Layton <jlayton@kernel.org>
