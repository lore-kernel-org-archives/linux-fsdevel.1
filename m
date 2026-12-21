Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864805;
	b=rko3cgfc0y6yiguJUIHFnHyxRSVlZWtIKarNGX/D0gBR+9EESmYro5hshoCxJ1uAM7Bq
	 87bPevgcoB69J61BX+849hTS2HsD4oEmWQAqINdc+f0S5O0y4yhGb61BmFVGHpYoaHmqZ
	 v9yUppvl+L5WakD6KUNC7tl9TPG0gT1GbORyVENxX2gAfslJ1ICEGPx0QDJTE1tKCe2rx
	 WBKRp+ll6qhdl1XCGHM2caQiDjhv5/2xWdGK0mjlSSDuPjlj+D7e5qM7yc8O6SeXqDSJa
	 sOEfgESmIaO4ensWBzhNqfAWoFVYjiB3fGkmIf6lUgV1ASsJHxyd8w35cpuf6VToWvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864805;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=w3YI3bNfNBak2WTvkVrrZnIdgg7fDqblB5w+VfVb0DM=;
	b=u1AsD7xSVJjKBzSFb/5b+CEwmwndIb8DQtFH1mvdqbwj42ZWCXf++fELyGPRKA90FvlN
	 rCVFCFuTXVQXW+o6vn2WM+4p0DZPA6uqcRx++xiyebrmR6A5cTpfwaJqZ5wT/g99M96v8
	 ux8I+gwygC2tmd3S0QDWLBmaIiNW6LNCdFmA4Z7i50Sfk2wCCd0LXJnooSOJg/AEdjtwj
	 DTqqikw4JfP1lOPm2VHBgPfJQ3n1n8S1m64jdywgl8d+aalPlufhRDbx9NLddDfNFXqy6
	 Ixzmwkn6YwhpcG7VyuWHZlha+7hRCdNSNwMh6FD1uf/t0YzObcyQ7yV4mu9KZ7oxMrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=IXhZz7gC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2Ik7swKd;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B96606A33C
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B96606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=IXhZz7gC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2Ik7swKd
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DBB151400204
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 09:53:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 09:53:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864804; x=
	1797951204; bh=w3YI3bNfNBak2WTvkVrrZnIdgg7fDqblB5w+VfVb0DM=; b=I
	XhZz7gCOCVB9KJr6jx3eb/W850JceO+PMb1ksmb4x2F8tCRN3qoErKBUICEpNq+T
	Q40dOPI7xkrWR46QGymSSMhOJ1x1r6kaKbD1nDykAfHU7w9OCFMcbph3QgOlh519
	hx63VzUDLIT+2Ca2GtYF82mYTOXARaKJS+5GRREDQ1ubUqdnXZZZ5iG+JPljnASo
	lQoAmvqY1XhBGx77cELUsyMO5WbpnI8iNAl1ycI01NkYZTmIPWd/L9u7Of+SyAME
	M1kWbu+B7WfvKkv9pnej0g30VOORBlwFSCRHlh2Z+qGxGnYmcDVEqtmqT+uG9xnT
	zwa0M/jSvymT9ZI5pTlEQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864804; x=1797951204; bh=w
	3YI3bNfNBak2WTvkVrrZnIdgg7fDqblB5w+VfVb0DM=; b=2Ik7swKdTfvqD5Na0
	VlASrQAfo0aip3VjnhXHH+QdajCh41aT2zWi0wu70Qd0LMQDlNLq1TCGP+k/zEww
	H5wFoxFdk1m+g96b9TL02tVBTWL/JrsGUKIcrBdT9E6dyWLYFi9Epn6hqBVFk9W5
	Qw4ryx1ONX36F0TMTJzVT08TeQVYyqazZ37ocfALu5f1NhBVGww4eccXBV1HVkva
	HNfDu/2dp4Qr8fJPgAnYsdaoDVa93IvcNz7/xT72qi02ACAyMXUD+voScVdBDsTD
	b54FnyRgDfNqTDfk8OsOoW1QRc3ogQow6aDWmNTJU9G361jpMC5c6xPDVE1uXKPI
	xa6wg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864804; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Pye3y2PnOqWyiCLKdozWcpat9M6Y8t/Mfjr/LF9InEoI6L3
	gQDY+YC3XK2U1d0paxxjfisqEfaKnsuDIQo1hzSs6CtKM3qUiuOeu7LTsHsi5xZI
	OfHPuqgSVnZBuJbgoruns8vzagQQg7SEdHhD3H8l8dHsz+XYjAdBa4k63hFGrtE6
	+n6Lyd4DUlnKUevKb2N4BhbfRP6OpKTRKQP6x8DhF2OhPpPYA4lQyNRRKGBbtycN
	sz05uF7l056ziHcSJZjBcKKE6ncHERvUOVbbHTo+Zo8HxRui/Us87K/equWWP9cP
	0QAu/kOezQSsyJcRM4Ya5eMtKipnwY/I7SCe2fA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pJ44zM+Ss9i9pKMM4fLkFdeZo6bOrd0Ht7tv+pnrqZw=:iR7w699QtL/eqdrMoA8t3ONE/N+TH7YpzfZra+WduUQ=;
X-ME-Sender: <xms:ZD0paxPp_lo2RcO5BFPcq4obfb_esFD-OQ_pscG6jXWPGVasiLU_7w>
    <xme:ZD0pa9Wa2uzX-Sx8wxHFiC9xvbwNE-p75__yQipG49F2817Hl64fLGHk6thUXQJf1
    RHkekn9L3fRESysrThmNzgpJZUlQYG4CKJV68lFooc7PrI9r3NzjSk>
X-ME-Received: <xmr:ZD0pa4yIioLA35uvvviIlne9MJJxxvLR4A3Us3Y0mAyycZBlOwn3JaTJYI5cDsaB1MHpvmOg_TKU-bt6PqcGAZKE>
X-ME-Proxy-Cause: dmFkZTFjMfgxwSj0GUpPfwHSdsoNK/h5dP2qFtsx4JjvHT1PMMQwYZgvDUaz2N5T0EMVQ9
    F3UI37jkaZG/+yBxDoHKF5wnLkX8kFGLPmyQs8255X5BNGbTQQm3afvSXYRloP76gA3Rfw
    jc0F1N+Qn+MbCRY+F80HWLMHCkPfiUSrSdyNZJbGn8Gv+heVB/fY66GaL+y2oTgmW9321I
    8kKfJDqFXeYE3Sa9sJmWew8XAEENYLy/m3SAoqDudwZFMPhPOs78IlTJ6DJMeYwvv3a5rz
    /ZAAud1MsShHFIe60EaF6k0I+/eWdn2LH2i8X992frl0cRozCMM0n18ryhgpvszrpX3mUs
    h6eeWayK+WxOhjAhW/PV+5tifeickB42Pqter3IDlWtWmVYsPvzlfxr8lZavlh2SfqwPSb
    7bx3rvRUvoJTvrETX/eJr7jurD9Q1+Te1O2+QlDtMMM6yBk35XsvFu9HxEmXKCjc2UkVbc
    +lPic2LkAUEOcQoWSil0sPiwCa7lEderuEGAB0I9jqzMOOmBML62bpXr0ac03flY5DoU+z
    fgRda+EEPqi2Twl6cQR5yq+vfRvELYGZqqly0hRwYsRCgoQhA/hbytl27fvmReAwY2yIPo
    jQOmZlvI6z0PkmJ/0fx7Jwb7xoFLhVxihWt/7YH5P2h1w/X+qgxMJZ/Po2fQ
X-ME-Proxy: <xmx:ZD0pa9Np8pB-0_AL57t5aocOcFfgDm8jK-xZutvR91yXVy_3pYwo2A>
    <xmx:ZD0pa6qme-kPF8ztfXPu3jsZqrh7McL-XYcC9LdT-WMsRkWdS3lI2g>
    <xmx:ZD0pa098nD-AVFDgurmWNb92UTarBQhRWA3NjACBQw9pUG8WvBSi6w>
    <xmx:ZD0paw2KGYJ7AxZrlxki4Np6HyiDRQ1y4iPydmXwR2ubgghUagdoeg>
    <xmx:ZD0payCpDpih2WInosQA5yuiJMrphYM5xdmrQo-GQ1xtJ8ZPYtJPATge>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:22 -0500 (EST)
From: Tingmao Wang <m@maowtm.org>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>
Cc: Tingmao Wang <m@maowtm.org>,
	Justin Suess <utilityemal77@gmail.com>,
	Jann Horn <jannh@google.com>,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	linux-security-module@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Stelian Stoian <stoianstelian33@gmail.com>,
	=?UTF-8?q?Maxime=20B=C3=A9lair?= <maxime.belair@canonical.com>,
	Juhee Kim <kimjuhi96@gmail.com>
Subject: [RFC PATCH v1 11/19] landlock: Check supervisor ruleset for cap and ns permissions
Date: Mon, 21 Dec 2026 14:51:45 +0000
Message-ID: <20261221145202.843816-12-m@maowtm.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145202.843816-1-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The functions get_permission_member_mask() and is_permission_quieted() are
created by factoring out existing code so that the logic can be re-used for
supervisor checks.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 security/landlock/domain.h     | 81 +++++++++++++++++++++++++++-------
 security/landlock/log.c        | 45 +++++++++++++++++--
 security/landlock/supervisor.c |  4 ++
 3 files changed, 109 insertions(+), 21 deletions(-)

diff --git a/security/landlock/domain.h b/security/landlock/domain.h
index f3bf3e256e10..54a3cba61d66 100644
--- a/security/landlock/domain.h
+++ b/security/landlock/domain.h
@@ -355,6 +355,30 @@ static inline void landlock_get_domain(struct landlock_domain *const domain)
 		refcount_inc(&domain->usage);
 }
 
+/**
+ * get_permission_member_mask - Get the member bitmask for a specific permission
+ *
+ * @masks: The permission masks to read from.
+ * @permission_bit: The LANDLOCK_PERMISSION_* flag to look up.
+ *
+ * Return: The member bitmask for @permission_bit, or 0 if @permission_bit is invalid.
+ */
+static inline u64
+get_permission_member_mask(const struct permission_masks *const masks,
+			   const access_mask_t permission_bit)
+{
+	switch (permission_bit) {
+	case LANDLOCK_PERMISSION_NAMESPACE_USE:
+		return masks->ns_types;
+	case LANDLOCK_PERMISSION_CAPABILITY_USE:
+		return masks->caps;
+	default:
+		WARN_ONCE(1, "Unknown permission %u\n",
+			  (unsigned int)permission_bit);
+		return 0;
+	}
+}
+
 /**
  * landlock_permission_is_denied - Check if a permission request is denied
  *
@@ -366,7 +390,8 @@ static inline void landlock_get_domain(struct landlock_domain *const domain)
  *
  * Iterate from the youngest layer to the oldest.  For each layer that handles
  * @permission_bit, check whether @request_value is present in the layer's
- * allowed bitmask.  Return on the first (youngest) denying layer.
+ * allowed bitmask (or its supervisor's committed allowed bitmask, if any).
+ * Return on the first (youngest) denying layer.
  *
  * Return: The youngest denying layer + 1, or 0 if allowed.
  */
@@ -376,6 +401,10 @@ landlock_permission_is_denied(const struct landlock_domain *const domain,
 			      const u64 request_value)
 {
 	ssize_t layer;
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	const struct landlock_hierarchy *hierarchy = domain->hierarchy;
+	const bool check_supervisor = hierarchy->has_supervisor;
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 
 	BUILD_BUG_ON(sizeof(permission_bit) > sizeof(u32));
 
@@ -384,32 +413,50 @@ landlock_permission_is_denied(const struct landlock_domain *const domain,
 		return domain->num_layers;
 
 	for (layer = domain->num_layers - 1; layer >= 0; layer--) {
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+		const struct landlock_hierarchy *cur_hierarchy = hierarchy;
+		const struct landlock_committed_supervisor_rules *committed;
+
+		if (check_supervisor) {
+			if (WARN_ON_ONCE(!hierarchy))
+				return layer + 1;
+			hierarchy = hierarchy->parent;
+		}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 		u64 allowed;
 
 		if (!(domain->layers[layer].handled.permissions &
 		      permission_bit))
 			continue;
 
+		allowed = get_permission_member_mask(
+			&domain->layers[layer].allowed, permission_bit);
 		/*
-		 * Current callers pass only permission types with an explicit
-		 * case below.  The default catches a new caller missing its
-		 * member mask.
+		 * We immediately check if allowed & request_value without OR-ing
+		 * it with any supervisor-provided values, as it is fast to do and
+		 * allows skipping fetching of the supervisor rules altogether if
+		 * the non-supervised ruleset already allows the request.
 		 */
-		switch (permission_bit) {
-		case LANDLOCK_PERMISSION_NAMESPACE_USE:
-			allowed = domain->layers[layer].allowed.ns_types;
-			break;
-		case LANDLOCK_PERMISSION_CAPABILITY_USE:
-			allowed = domain->layers[layer].allowed.caps;
-			break;
-		default:
-			WARN_ONCE(1, "Unknown permission %u\n",
-				  (unsigned int)permission_bit);
-			return layer + 1;
+		if (allowed & request_value)
+			continue;
+
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+		if (check_supervisor && cur_hierarchy->supervisor) {
+			scoped_guard(rcu) {
+				committed =
+					landlock_get_supervisor_committed_rules_rcu(
+						cur_hierarchy->supervisor);
+				if (committed)
+					allowed |= get_permission_member_mask(
+						&committed->allowed_permission,
+						permission_bit);
+			}
+			if (allowed & request_value)
+				continue;
 		}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 
-		if (!(allowed & request_value))
-			return layer + 1;
+		return layer + 1;
 	}
 	return 0;
 }
diff --git a/security/landlock/log.c b/security/landlock/log.c
index c132b343f0ee..f58f55fcb425 100644
--- a/security/landlock/log.c
+++ b/security/landlock/log.c
@@ -457,6 +457,41 @@ pick_access_mask_for_request_type(const enum landlock_request_type type,
 	}
 }
 
+/*
+ * Check whether a permission is quieted by either the domain itself or any
+ * supervisor rulesets attached to it
+ */
+static bool
+is_permission_quieted(const struct landlock_hierarchy *const youngest_denied,
+		      const access_mask_t permission_bit,
+		      const u64 request_value)
+{
+	u64 quiet = get_permission_member_mask(
+		&youngest_denied->quiet_permission, permission_bit);
+	if (quiet & request_value)
+		return true;
+
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	if (youngest_denied->supervisor) {
+		scoped_guard(rcu) {
+			const struct landlock_committed_supervisor_rules
+				*committed;
+
+			committed = landlock_get_supervisor_committed_rules_rcu(
+				youngest_denied->supervisor);
+			if (committed)
+				quiet |= get_permission_member_mask(
+					&committed->quiet_permission,
+					permission_bit);
+		}
+		if (quiet & request_value)
+			return true;
+	}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
+	return false;
+}
+
 /*
  * Whether a quiet rule silences the denial: the rule must cover the whole
  * denied access in the layer that denied it (a quiet rule in a non-denying
@@ -488,11 +523,13 @@ is_denial_quieted(const struct landlock_request *const request,
 			  LANDLOCK_SCOPE_ABSTRACT_UNIX_SOCKET);
 	case LANDLOCK_REQUEST_NAMESPACE_CREATE:
 	case LANDLOCK_REQUEST_NAMESPACE_ENTER:
-		return !!(youngest_denied->quiet_permission.ns_types &
-			  landlock_ns_type_to_bit(request->audit.u.ns.ns_type));
+		return is_permission_quieted(
+			youngest_denied, LANDLOCK_PERMISSION_NAMESPACE_USE,
+			landlock_ns_type_to_bit(request->audit.u.ns.ns_type));
 	case LANDLOCK_REQUEST_CAPABILITY:
-		return !!(youngest_denied->quiet_permission.caps &
-			  landlock_cap_to_bit(request->audit.u.cap));
+		return is_permission_quieted(
+			youngest_denied, LANDLOCK_PERMISSION_CAPABILITY_USE,
+			landlock_cap_to_bit(request->audit.u.cap));
 	/*
 	 * Leave LANDLOCK_REQUEST_PTRACE and LANDLOCK_REQUEST_FS_CHANGE_TOPOLOGY
 	 * unhandled for now - they are never quiet.
diff --git a/security/landlock/supervisor.c b/security/landlock/supervisor.c
index 3d4e4bbbe744..1bbc7fc4f559 100644
--- a/security/landlock/supervisor.c
+++ b/security/landlock/supervisor.c
@@ -90,6 +90,10 @@ int landlock_commit_supervisor(struct landlock_ruleset *ruleset)
 		put_committed_supervisor_rules(new_rules);
 		return err;
 	}
+	new_rules->allowed_permission = ruleset->layer.allowed;
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+	new_rules->quiet_permission = ruleset->quiet_permission;
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 
 	old_rules = rcu_replace_pointer(supervisor->committed_rules, new_rules,
 					lockdep_is_held(&ruleset->lock));
-- 
2.56.1

