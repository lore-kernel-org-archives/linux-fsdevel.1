Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128677;
	b=L0hdqtWqDczp+kQ1f+icihhkiziZBAkFvGYd22HMsZh9eSS/Gw9SeYeuGQjYHorYX5dD
	 79WleOlz7h8Ete/5rFjAsJCq/spnjUnoDrESg85K+Rqr7txykiVoMThtcm2uMm27UovpT
	 pVKvEFe9d24mbq0gILT+uLgbjoB0xklheZe8HKHJ0KyrDSWnQb7t8WfRlkQbwZx5uek8x
	 29cCTdk5M71rqsXdLqCMGf+F1JyUpJHHq6ZCQFPbQt2TpJsW4YwTbm+RqAMMv0oNvmPG4
	 0B5B3qRlexWCp1q0/MnNhqKFeE+ZYqY9n6zqGbTA3Kx2Gt+GjpszvS1OinvqiLIqszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128677;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gCTySrvkb0a4OnbY6XZdmaCj847pFVPCNqnv7XnPlg4=;
	b=Umq42OtzzHlTKjvmXff/kzOI9RXJ4P//cRL071TLw3kqp0oc6sJXRrYB3WaM6uqALGDz
	 6we1eDad9U2GEmFxYjMbpP3OCaG1c3BJrccbhbq7WUuJ/AeToFPy1X1mXwEEvZ6jrBE5w
	 HcEFKeue5bjhv1zq5WF/ah9r6P4yVeqx5Qo0mnzYwFXiCrglwbcRUNIqWrD4T5FCZlKO7
	 YIQSFLA6VN/UrNqFn7rwIQxL+IxtA7AtNjxHyRHzt1c+ZWeE/vEWlEUCpbM/wIqhHtVyT
	 QfnaacHCZirjMdIRiCQg34aEL/3SeGCk5bo4UEF0OLIxiwjxw826Wzhaa2yMMihD2wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOyDMlSq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D4A606A681;
	Tue,  1 Dec 2026 12:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOyDMlSq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F4B51F00898;
	Tue,  1 Dec 2026 12:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128677;
	bh=gCTySrvkb0a4OnbY6XZdmaCj847pFVPCNqnv7XnPlg4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VOyDMlSqpgbRS946//IWvEJ/+JviiX7tr2ig3PUVB28T0hm9PWfjs8zzk74z6dBjh
	 759CdyZje3pNgBq0U/SdaS91RxCChuAO/7vKgGDkcB65qECCCZUyncljVbnIlYUzMW
	 F/lHkDCKYu21QF3YaznO0t4oiUKtsYZ55teyJa3g/nTxFAPDnl9tC8x35zDod/dZPf
	 rKledEIzsDtq7EKCxOf/2rbz49/WMEIIDwJ9nx6g754i0SwkjvL9g/5W1sPUlM48Kk
	 8P+vEBzJY+W2yQqWr0gWnKJQFpQhxA8dHCM0kmV9PFfaDYA3tHAEB/yV7lJeNq35gB
	 HYG3Rj8IOPEpA==
From: Christian Brauner <brauner@kernel.org>
Date: Tue, 01 Dec 2026 13:37:26 +0100
Subject: [PATCH 2/4] mount: don't let an empty mount namespace undo a
 chroot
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
Message-Id: <20261201-work-mount-empty_mntns_chroot-v1-2-070c96c234bc@kernel.org>
References: <20261201-work-mount-empty_mntns_chroot-v1-0-070c96c234bc@kernel.org>
In-Reply-To: <20261201-work-mount-empty_mntns_chroot-v1-0-070c96c234bc@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, Josef Bacik <josef@toxicpanda.com>, 
 Serge Hallyn <sergeh@kernel.org>, linux-kernel@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 Forest Huang <foresthuang3@gmail.com>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=1487; i=brauner@kernel.org;
 h=from:subject:message-id; bh=WrQ/imS7airU02HWQefXqvoWk0yZ0Zi3s9O3/ionSPc=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTz7Z9RXyf7TbZDVULvdd//pg2/udK8L2yf+olrmcoN8
 /ar+TclOkpZGMS4GGTFFFkc2k3C5ZbzVGw2ytSAmcPKBDKEgYtTACYSl8rI8N3q+uTlp7SSQlO+
 PZ4R8Iizz6lm0j+GpxzPg9IaZ2neucnIsErz6ZcGuRWlFnHJle6WqjJ+nqf2P40MMXl7KcyI01u
 eCwA=
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

CLONE_EMPTY_MNTNS resets root and pwd to the root of the new mount
namespace. For a chrooted caller that means leaving the chroot. setns()
requires CAP_SYS_CHROOT for that but here CAP_SYS_ADMIN was enough.

The new root is an empty nullfs so no files become reachable. But the
caller isn't chrooted anymore and can create user namespaces again. The
same goes for a task rooted in failfs.

Require CAP_SYS_CHROOT if the caller is chrooted.

Fixes: 9d4e752a24f7 ("namespace: allow creating empty mount namespaces")
Cc: stable@vger.kernel.org # v7.1+
Reported-by: Forest Huang <foresthuang3@gmail.com>
Closes: https://lore.kernel.org/CA+_=DuRsVXZuvxJuGBmLX-9=p-K9wa0k+4EW9F_hOJU_ATbCQQ@mail.gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/namespace.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 82738b818c1d0..4acd6f0773530 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4431,6 +4431,15 @@ struct mnt_namespace *copy_mnt_ns(u64 flags, struct mnt_namespace *ns,
 		return ns;
 	}
 
+	/*
+	 * An empty mount namespace resets root and pwd, which takes a
+	 * chrooted caller out of its chroot. Ask for CAP_SYS_CHROOT then,
+	 * like setns() does.
+	 */
+	if ((flags & CLONE_EMPTY_MNTNS) && current_chrooted() &&
+	    !ns_capable(user_ns, CAP_SYS_CHROOT))
+		return ERR_PTR(-EPERM);
+
 	old = ns->root;
 
 	new_ns = alloc_mnt_ns(user_ns, 0);

-- 
2.53.0

