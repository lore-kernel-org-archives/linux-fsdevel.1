Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601018;
	b=N+OGs2qE314pKgILFwb7V8IhCkimNfkvUW8F9O9reEjHs55zQI/f6bYr2O4M+sl5N9yR
	 IAJcvjIHOjqKg3a/rO2GtJkne2kvFnJwInx6XjbXx5ls7zMP64NUvhheXMenfYi87BePp
	 M3wSFUF9DGS+FLOcst4ZVRFd1p+Yrkh84WGcLTSajr8EZozH6pfn8Jb86Ou4hyGn3BkE3
	 4t9gMQGA2mLZH0v5TMcYdcPH8pUlLSp3359MOz/YPE9hiFOBnKrTw+oYkWKIZwbue4uLM
	 QPSp78vIqbp1aDh4LNBZxarXYbFh/qgMe0a90UnEj1z27wVC1JbAvCidCaFGUkNoG0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601018;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xjSr8ZMetUfCMOJuWfZcr7XFv3QFxEoKXYSpwHmLqFU=;
	b=zaa0v3+8DXfNZUI2EH0c4kXglGs2PToHEuC1hTPAzKRD6qYl0r3WE601lpt6CTGYpIjP
	 5ibnQZGPBmGQ48DrsVlthXIVjgMMJJtlaOq1W3dUXO06WGKx/gKcQW43j8pfPTurjqpBM
	 nciznLIptMq7MR9FuAB0PRJeWsZ0x7hMpboh8Z9iLFQrFz5MV94RKPF6l3PXK/9hwkVOL
	 T5tPgUOQ8KcIzhN7QcBmRYBxg02cLMdQNEwFYUNjsPieKk5NHwo3hxcrDx8UC92yTS2WS
	 u0eFjCsNg2xNtNza1J7ftJZqWt4yqDOmwQVXQeI5OSiJgH/U24b4r7nC1yz3Y/ArnPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1BE606A335
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 03:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA1BE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d75e27ae4so285650eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 19:23:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601017; x=1799205817;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xjSr8ZMetUfCMOJuWfZcr7XFv3QFxEoKXYSpwHmLqFU=;
        b=EvHlE/18KeCZcZKvJgtaW9V/UoP8zzV1e5l0bW6SRuKpJMpERIi5YB2hlzdo7/WF0K
         8UE4Cga5FN1S7gRblryO03twaCB4nC4EQfYjtrT5WRC3jzkMhteGF45bHH65sbaWBPYg
         4brp5QlP84M3R14S8Jxllnoa1jNKSO1YDXN5eNZkfF0NI5G33Oc52X1iSZ7YllUDH6N3
         Uth/BPzq6SlMKUMmezVrqsgyPDHSC7G9k1p7HTwy5WmEiqBgyrsOc7/j6ONi2AAsUv6D
         c5mRILSClnLeJiFKflR/eMZOBPIl2bGX33sUjMcQcEamIijVYCl4dIjVtXVs9SdO+Lbs
         FqDA==
X-Forwarded-Encrypted: i=1; AL+hErF9unlv8YChJPzm6bRFTU1MVXdPmZFcx/7As4UEGb1Riecqf0mPIdy185KNtvtumT17DAbd6DPZ/ygZVBs5@vger.kernel.org
X-Gm-Message-State: AB4q+uFhLuBhm1mqvMsb2tXIbnogdvBYPkYKapXsbFh1kFWXrrZSeMZ0
	SxzZSC6LXrPMyyQGpNIlrMIXKRctibal+fPgO0XPRQQuXSLAwRxf/9bl
X-Gm-Gg: AZFdTZfRlQ50nT+v49yHF67FVqcHlPp5+iR9UTnz1KK7SAA7z/dQwYHXn3YeFUXf+Sg
	bAXdmZZHPV3D0FVNSdojIcton5zOhlsVRo8aFykwnhzppUBCMBK+YRJioXhZIScu9ukaGffkZk6
	35d3wwzoKw6pMHswEGkDXwY9oMHnBTQM3h1F7jOuII+2tUT2vMQk/wM15Bo0x9B/rzBoJlNlWP0
	COGfm9ymiNeVYrofVs7ysaWbqJ0GEleoXnZT7lz2bSMYt0peNS1VWmbug/b/MYV4H33Ltb5E05a
	XaBf5DUrWCMFBFAuxdP0U0pTPaSrepzfHyGOwpyXjpQAtFHNPoaj1WO0BuJOGX2EVBtJbpnfgsG
	AAMGqibFPpU7FfNWdMV8M1fG5/Hii/uXKTYlvgi4815X7BzEhreUyVoDUOZQ0wXrypSSoIIhyqd
	oLH1o3iRNxwEs46D0wyzlWJSiKUCgT8jeh0C7RcFKsJCaYG74PqaIs7P28f1ekNj5WHGaC4u1nd
	jzb2eM5s2v4+LiDabTN3viYK3NMMmgo/pBYPx3x/WktEoGuw250iE/6Kcpo7vnA49r5W4dUQENB
	frBwMXh9zqO9Qiw3ELqeWIe0eOUHSiUOwwuROQbiwAc9xbaAMK4=
X-Received: by 2002:a05:693c:23c9:b0:38d:74:dba3 with SMTP id 5a478bee46e88-38d0074dde9mr37004428eec.14.1798601016638;
        Tue, 29 Dec 2026 19:23:36 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm49296256eec.13.2026.12.29.19.23.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:23:36 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: brauner@kernel.org, ptikhomirov@virtuozzo.com, alexander@mihalicyn.com, viro@zeniv.linux.org.uk, jack@suse.cz, dhowells@redhat.com
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: [PATCH] namespace: prevent cross-userns propagation from detached mounts
Date: Wed, 30 Dec 2026 11:23:31 +0800
Message-ID: <20261230032331.903640-1-yifeichu24@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A detached mount created with open_tree(OPEN_TREE_CLONE) retains the
propagation state of its source. In particular, clone_mnt() joins a shared
clone to its source's peer group unless the clone is explicitly made a
slave or private.

move_mount() allows an anonymous mount namespace root to be attached and
checks mount privileges only for the destination. A task privileged in a
child user namespace can therefore attach a detached shared mount created
in a parent user namespace. The mount remains a peer of the original, so
mounts and unmounts below it can propagate across the user namespace
boundary.

Require CAP_SYS_ADMIN in the user namespace owning the detached tree when
that tree contains shared mounts. Private detached mounts remain
transferable between namespaces, as intended for mount brokers. We also
remember whether an anonymous source tree crosses a user namespace
boundary when attaching it: after removing it from the anonymous namespace,
the parent-based check no longer detects that boundary. Lock the tree so
its mount flags and covered mounts receive the same protection as other
cross-userns copies.

This leaves same-userns moves unchanged and still permits the transfer of
private detached mounts. Callers able to administer the source user
namespace can still move shared trees; an unprivileged receiver can no
longer use one to affect a privileged namespace.

Fixes: 44dfd84a6d54 ("teach move_mount(2) to work with OPEN_TREE_CLONE")
Cc: stable@vger.kernel.org

Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/namespace.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/fs/namespace.c b/fs/namespace.c
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -2810,6 +2810,7 @@ static int attach_recursive_mnt(struct mount *source_mnt,
 	struct mount *top;
 	struct hlist_node *n;
 	int err = 0;
+	bool foreign = false;
 	bool moving = mnt_has_parent(source_mnt);
 
 	/*
@@ -2827,6 +2828,9 @@ static int attach_recursive_mnt(struct mount *source_mnt,
 	else
 		user_ns = ns->user_ns;
 
+	if (source_mnt->mnt_ns && is_anon_ns(source_mnt->mnt_ns))
+		foreign = source_mnt->mnt_ns->user_ns != user_ns;
+
 	/*
 	 * Preallocate a mountpoint in case the new mounts need to be
 	 * mounted beneath mounts on the same mountpoint.
@@ -2902,7 +2906,7 @@ static int attach_recursive_mnt(struct mount *source_mnt,
 		struct mount *q;
 		hlist_del_init(&child->mnt_hash);
-		/* Notice when we are propagating across user namespaces */
-		if (child->mnt_parent->mnt_ns->user_ns != user_ns)
+		/* Lock the tree when crossing user namespaces. */
+		if (foreign || child->mnt_parent->mnt_ns->user_ns != user_ns)
 			lock_mnt_tree(child);
 		q = __lookup_mnt(&child->mnt_parent->mnt,
 				 child->mnt_mountpoint);
@@ -3745,6 +3749,17 @@ static inline int tree_contains_unbindable(struct mount *mnt)
 	return 0;
 }
 
+static bool tree_contains_shared(struct mount *mnt)
+{
+	struct mount *p;
+
+	for (p = mnt; p; p = next_mnt(p, mnt)) {
+		if (IS_MNT_SHARED(p))
+			return true;
+	}
+	return false;
+}
+
 static int do_set_group(const struct path *from_path, const struct path *to_path)
 {
 	struct mount *from = real_mount(from_path->mnt);
@@ -3991,6 +4006,13 @@ static int do_move_mount(const struct path *old_path,
 		 */
 		if (!anon_ns_root(old))
 			return -EINVAL;
+		/*
+		 * Shared mounts can propagate changes back into their peer
+		 * namespaces. Require authority over the detached source.
+		 */
+		if (tree_contains_shared(old) &&
+		    !ns_capable(old->mnt_ns->user_ns, CAP_SYS_ADMIN))
+			return -EPERM;
 		/*
 		 * Bail out early if the target is within the same namespace -
 		 * subsequent checks would've rejected that, but they lose
-- 
2.47.1
