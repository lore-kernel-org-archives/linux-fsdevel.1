Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638656;
	b=aGzXPa7ShMOJ4VCdwaQriik+d7xJDEWBYwUE6Rjb+kqRbChPGMBM3Nra+rSzJtHZokos
	 J342QhjdT5Z7CjdSfbclC+xKTpmVkEBvzgzqca2hhU/XNWZqNX/xMp2kPaKL53D9dLxyQ
	 0P8le3pZMyTyTnqZivu1tLhDi80tdL//e/2Mzzzt5Iz+gPO6vcHzL1L1ejOZrcnPNFBPA
	 lK2OBlPLQcbApWY1Xs2ReFPgYs/eiUpDi3AQaSuhUzq8wrSaQDlx3K2zremeM3FPKE2GL
	 i/KfUqDH5SOiKqZ9DqSMBjvHZifgKCERC7JV9YxHzKmFz2+yAhEqlOBXkDXXtIAXSVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638656;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DxKvXqJt73LBAPCyPZiSDSoYuQ070vCqrLA0IgTsIzY=;
	b=Xg/Kpfw35bH6xVEnBBi+SjNQbWkSEd97TMQIBMHrSaXRilzIeK8k5prQ/X295urek2H0
	 diYkfaUhXwkHlWY6l/E9rPqdVYWuhqjXQ6Tp4GuxGeY90uMNbYQLN8gfPpM3VZLECYOiH
	 YOXZxESLd2TssXQZpqVGFa9mBCAYWizvPsrRTSF3mv6AWzYelv5NLjSkf6qBsFxrAWFUn
	 5NIbRo2UdGoV3sqLJ6uKeerPRprZ3nutEG4yPyOAMNnHlqnzB1Wq1+uE7+yRTamDByxzD
	 zC/1iH4VqRGGnEuJmSy3XfbPaesVMB+NqFbPduhPjT7gw7KGTa+HOESBTz0QDiUkqqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE55OqY1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C9D606A31D;
	Mon,  7 Dec 2026 10:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eE55OqY1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA70F1F0093B;
	Mon,  7 Dec 2026 10:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638655;
	bh=DxKvXqJt73LBAPCyPZiSDSoYuQ070vCqrLA0IgTsIzY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eE55OqY1SAyDWqfi8mYC1PVO9yN2GD6DKNsmfvAO6eTsldjlhOq6LEQLJP2/ZXRnx
	 p887RkoWXIX1Nu3o/MK0uzxJ+FMnoiUQBOGvg5gCq9EkJkZHApCOnQcpHbtdhZ1Y1Q
	 GAPX1tDDnJvRiuQs/eYksjFVir34jcRzY/rBfTbndiV6A/4JPLU0XI7FC3NRO5kPzv
	 uQtbyggTylqy9B65yOd3yMq/pfhQ/MZ86hCZfaU+EeP+RqKJowmE7S4SJrerOX2IpL
	 DPtzXyDhFG+dieKn91Z4Sp0R+yiZxud/a6WdokzCI5rzan432lU6TlkJ+8cnZQ+CMK
	 LjaG80lvAlMLQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 11:17:03 +0100
Subject: [PATCH 2/3] fuse: allow to set fs.fuse.userns_mounts_disabled at
 boot
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-fuse-userns_sysctl-v1-2-80c8613af5f9@kernel.org>
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
In-Reply-To: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: adrianvovk@gmail.com, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, Jeff Layton <jlayton@kernel.org>, 
 Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
 linux-doc@vger.kernel.org, fuse-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4629; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lHzWSu7q+lsuS/R0kcHE74yE4ErCQnhrT1IOARhADwQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFoeznwpw/9cYY9In1PhpiCqX5+UPR27+9KdI7
 ApLmkb+l3yJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxaHswAKCRCOsFbVPuyx
 LWKoD/90kWg9oKdT+US3ViNlEBRluII3t2BPpn4cUXQzIbxbqVOECpxo8tIoojMX/CmVbw+vm4D
 99Z7OWX0XDqkpTKQ2itdWAYjY5ZEctcN05QFj0AaN5hKeUTV+ftay1jWYNBV381h7jm2V1k0bIQ
 eycFhCPmENic6d95dY2+NU7fl2gD2Fm8xHdmJY6Pk+y9kh/0dSJkGMIuflwM958VTA8wRV/BM2p
 ifJ0gBQoybmMar6OEXvu4sc1DvgCBdggpiaGbo2StJatahb+2zcwSJDFAUaZAeqbZLfbNkrNDB+
 2khlRX3HZ2sSsvumRLoQ4FOuP0ykDY9qAuVDa2YDDK+GZlY37r36BW9oFlvmJLKl+1KwxPvTPws
 Sj6kw3N3LqrKi+JvzKAYwhzThPWRgrJappQNY5cM0WhirDjO7hZ/Vh8apMWAe8lxefM06k76ls/
 wWdhz//xHCUV7YHNYULrjeFURUHuybvVMKdBBRZUk4ObolMaQnzV0wWUCmvpQQFjDukDF8g0m0P
 TdVVsegEdb2Mh2XpusOM+14MPsmZSzwYItbc2iwQnpYDTR47fwUCsz8HyhLhN47DV2lqXeqkNxQ
 B+bD0ZCp70HilyAVySU1jtrkJ/GZLWCcMTtOwWxOavKeL86z5Rci74C3rTjvFassLRFKoPjh3qd
 lI3GkRusfPTmJNA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The sysctl only exists once fuse is initialized. If fuse is built as a
module that's when it is loaded and any user can make the kernel load
it by trying to mount fuse. So setting the sysctl through sysctl.d
leaves a window during boot where mounts from user namespaces are still
allowed unless fuse is loaded early enough.

Add CONFIG_FUSE_USERNS_MOUNTS_DEFAULT_OFF which makes 1 the default,
similar to what CONFIG_BPF_UNPRIV_DEFAULT_OFF does for
kernel.unprivileged_bpf_disabled.

And add a userns_mounts_disabled module parameter that sets the initial
value, e.g., fuse.userns_mounts_disabled=2 on the kernel command line.
That also works for a modular fuse loaded through modprobe and it's the
way to get the locked state before anything had a chance to mount.

The module parameter is read-only in /sys/module/fuse/parameters/. The
sysctl stays the only way to change the value at runtime so there's a
single place that enforces the lock. Invalid values are refused. For a
modular fuse that fails the module load, a built-in fuse keeps the
default.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/admin-guide/sysctl/fs.rst |  6 ++++++
 fs/fuse/Kconfig                         | 17 +++++++++++++++++
 fs/fuse/inode.c                         | 24 +++++++++++++++++++++++-
 3 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/sysctl/fs.rst b/Documentation/admin-guide/sysctl/fs.rst
index 014191aa5ad6..e971742db02c 100644
--- a/Documentation/admin-guide/sysctl/fs.rst
+++ b/Documentation/admin-guide/sysctl/fs.rst
@@ -391,3 +391,9 @@ namespace.
 2 fuse mounts from non-initial user namespaces are refused and every
   write that changes the value fails until reboot
 = ===================================================================
+
+The default is 1 instead of 0 if the kernel was built with
+``CONFIG_FUSE_USERNS_MOUNTS_DEFAULT_OFF``. The ``fuse.userns_mounts_disabled=``
+module parameter (on the kernel command line if fuse is built in) sets the
+initial value, for example to 2, before the first mount can happen. It is
+read-only in ``/sys/module/fuse/parameters/``.
diff --git a/fs/fuse/Kconfig b/fs/fuse/Kconfig
index 3d1e52896b87..b7314d937de9 100644
--- a/fs/fuse/Kconfig
+++ b/fs/fuse/Kconfig
@@ -19,6 +19,23 @@ config FUSE_FS
 	  If you want to develop a userspace FS, or if you want to use
 	  a filesystem based on FUSE, answer Y or M.
 
+config FUSE_USERNS_MOUNTS_DEFAULT_OFF
+	bool "Refuse FUSE mounts from user namespaces by default"
+	depends on FUSE_FS
+	help
+	  Set /proc/sys/fs/fuse/userns_mounts_disabled to 1 when FUSE is
+	  initialized. FUSE can then not be mounted from a non-initial user
+	  namespace and CUSE servers can not be started from one. Mounts from
+	  the initial user namespace, including the ones made by fusermount3,
+	  are not affected. An admin can allow them again by writing 0 or
+	  lock the setting by writing 2. The fuse.userns_mounts_disabled=
+	  module parameter overrides this default.
+
+	  This breaks rootless containers and anything else that mounts
+	  FUSE from inside a user namespace.
+
+	  If unsure, say N.
+
 config CUSE
 	tristate "Character device in Userspace support"
 	depends on FUSE_FS
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 74ca0c249512..2db53fd38a8d 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -35,7 +35,29 @@ DEFINE_MUTEX(fuse_mutex);
 
 static int set_global_limit(const char *val, const struct kernel_param *kp);
 
-unsigned int fuse_userns_mounts_disabled = FUSE_USERNS_MOUNTS_ALLOWED;
+unsigned int fuse_userns_mounts_disabled =
+	IS_ENABLED(CONFIG_FUSE_USERNS_MOUNTS_DEFAULT_OFF) ?
+	FUSE_USERNS_MOUNTS_REFUSED : FUSE_USERNS_MOUNTS_ALLOWED;
+
+static int set_userns_mounts_disabled(const char *val,
+				      const struct kernel_param *kp)
+{
+	return param_set_uint_minmax(val, kp, FUSE_USERNS_MOUNTS_ALLOWED,
+				     FUSE_USERNS_MOUNTS_LOCKED);
+}
+
+static const struct kernel_param_ops userns_mounts_disabled_ops = {
+	.set = set_userns_mounts_disabled,
+	.get = param_get_uint,
+};
+
+/* Read-only in sysfs: the sysctl is the only runtime interface. */
+module_param_cb(userns_mounts_disabled, &userns_mounts_disabled_ops,
+		&fuse_userns_mounts_disabled, 0444);
+MODULE_PARM_DESC(userns_mounts_disabled,
+		 "Refuse fuse mounts and cuse servers from non-initial user namespaces "
+		 "(0 = allow, 1 = refuse, 2 = refuse until reboot)");
+
 unsigned int fuse_max_pages_limit = 256;
 /* default is no timeout */
 

-- 
2.53.0

