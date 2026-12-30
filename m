Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665165;
	b=HY1LRNhIXOS1FLz4cOzS5DkNYXbrCVtdoj+ZIEV/c5mLLNr0kqQ6kGT4R2wphu726kAK
	 8L3rUg3QwDz4KCDSLslPM/m8NRuEdA8rcjo+VHzstDj14rrmx8moigersi32AC//qrVOO
	 7A12NTPeDED5JXUwuZQtt8m1loqtIt18uLZ49TbMFHqqJdova0Oj5ncjiqb5L/czcIbeP
	 e3i8qbsrnCvfqxo9YtwFXC6MxunigppkKvahc7bmw75AIyJy8ePETcfjvG6t5Tqm1BOCp
	 sXc4jESsspbzD6GNFy9J3ephHlWrIaxi1G2seOJW030woeSUF6xgmNrHT6m8MV8aGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wLHg+4Bz2te6niRfo/ulEkDWy8cCN7tHoszgWSiFN14=;
	b=cWKxIR7CHEEIoUK0wG+N+5jfxWFwpR6FhVdzgXS9YvcZ5OPRd6B4EOh/UJvQCKTXr3Gw
	 iPb9k6OtF3MugrpYHHEb//AHqYQyWZwKgGiomdhVg0YMEUCFnwrT3cgZyctfpL4o5z31x
	 hsdbQ+5CyC66QK5eSoxwmhFqIWqwEamFUq4NaBF0iNx//ey/8qc6hP3l9k0aZC5Vc5iAP
	 Nw6lDqSJSF2M54/vB4PgQtR2ZR4imSBRVhDSTepgydzlzg8xs292J6WFBSkfxz6LMsRj1
	 krlhlF88AbDgbAe9QBSu+KQJWP+D5PFkjXqKsL7omjrdgGV0xHuqHwa05drzirI2Vww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sF8P2ojg;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45664606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 21:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45664606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sF8P2ojg
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so49527555e9.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 13:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798665163; x=1799269963; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wLHg+4Bz2te6niRfo/ulEkDWy8cCN7tHoszgWSiFN14=;
        b=sF8P2ojgGK1wCEDhYYGPcJytiW/bHqTXc3Py63u6stfKLWtRybDYQxG5rMy37owtxy
         zmgTvR3K3l00TY7nBVZJpTzG1Jde3PyMLRhfTMHZXOcWCHfGDg5jkDQbBLxjweq6LCJ8
         IzjeI1O+JuOubTLENU0WvaToTUm+NlU26i0MgSWu61BndfpBAESMaGiVHO0YBttHzT4U
         cH6eQ9xP4FQMqn2ld489yX0pzZnzIIkYRzqMibsitrAWTVGsckWG14OJhkIWwQVLZm43
         qTNstkei7nSlUx/g8JLrfpj6YhAYP0B7HbRFo6qA7hQJoSg/6nK2JTMG+NwuohadHXDH
         tLeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665163; x=1799269963;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wLHg+4Bz2te6niRfo/ulEkDWy8cCN7tHoszgWSiFN14=;
        b=AaaxsLvhuXj3bp0PH1lQH5QisD/s5MbqtH89OrskRjhOkzLMvoGQG9UVPKR58X5wGP
         gXw4zo15lrwteQhbmougzYu3xIccD4N5hA4+ctb4X8+eqKZSFiSrQBhwvKVTgCelg7xH
         gz7FlhE1xbwddq1ZVDjWDl5ad8Cbtvvmb6aGVw8PfnLQRoumYzxdatoRoCPqPLGJgt3D
         agc/TV7fAETDuRUHOhSAMpqR96XD2fUdMhYCrAhVjSgkiLS3XGAFtMV8wcDADCAB2OkU
         MyXRR6JfzIPPUFx01ZEzVitp9JyHk5H6uSU7R0Xu1vOzZ9E1DffDHXPwypvO8aygfLML
         Uggw==
X-Forwarded-Encrypted: i=1; AL+hErG1otebvEbkDUtNInVqK9Xh6uJKPRyGz7pvotyKrLwEP88b+JwDsIk/qEb7eqtCl7OaKRo2odWGe0m+UXC9@vger.kernel.org
X-Gm-Message-State: AB4q+uE4jewgSUIt1gB+F+EprGpxy7HmuiAD2xgEOt9Oti2q/Ey8OfjV
	CzVOwhFIQ0kJpLSKfSpEgKcHtO6mOY886mp5g4tVR5undmr+Q0GzLc3+
X-Gm-Gg: AZFdTZdAuTNz9YrHc/pu9ygszqaQIfOlkqckyunukURh4cB8mVken1FrMMALlYkfSSX
	Ha3l+BWTEoS4Ji8RdaTaQOzzEii6Xp+FP49J7xki4XcfqNUV4zz1R43cLUWBFQvcQxd4BPFh8wr
	plvF9q7rNWIhxm1862t84cF14wTJSAGG68PM8jFkZRG8b1Yv7iD5vY1q0xpXts1oHnK+63YEYuO
	h8WKvmcXmV6OaeLNJvYgo/IQ5mQrvDCVAmLooa/Qhwkqe10GursJ/8PUNMp8Yryfw3RNKWyrj3w
	qJqSYTT6oZInbEvlw6sJUByZ9QViIbgz7MDzAkXZIl2zfK91xqQWPPwU5Cn2Q2FjhptraQDAmew
	1Gpq2WThz8eViQAJKKvfJj7rE7aWfNMjvH+hhXOlYo2/ANjzNjme3e8/AIGpyKolW3aq6Z9qtpc
	AZdMFofpJejNP5aVpITdTVPTGjZhUGvaEvfhmUJHpnf4cbOzF0K8rcNjegVobUgmbeGvBPg8Tf3
	8WaTlXkd9obyGhlyOWv9FGybhUy+ypSpQT2jl6lco9FOW1+c0YjWRsu8m5rvdamFvRv1R4oo6nt
	dVytqtJRECvoyFTS7IBEPah9HngHc06NM6fm6fSj1GpdwkgTCnEwQdZ04JDF+6FHBufao9zSsqk
	2h+xzAfDwIjT4xh1WRDawdewhl7HDcQ0M0dOHpSrDx0j2QNyieXkHe3DNYdss62B8ZKzIvKNEO4
	jADc1wfGXSibqOC6fnGxQuCJyMFi05NQ==
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr327978005e9.17.1798665163538;
        Wed, 30 Dec 2026 13:12:43 -0800 (PST)
Received: from localhost (79.103.16.154.dsl.dyn.forthnet.gr. [79.103.16.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm749046165e9.12.2026.12.30.13.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:12:43 -0800 (PST)
From: Asterios Panoras <asteriosp98721@gmail.com>
To: dhowells@redhat.com, marc.dionne@auristor.com
Cc: linux-afs@lists.infradead.org, linux-fsdevel@vger.kernel.org
Subject: [PATCH] afs: Fix double free of the address preference list
Date: Wed, 30 Dec 2026 23:12:00 +0200
Message-ID: <179866512076.2885586.8712418551477042415@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

/proc/net/afs/addr_prefs lets the administrator set which server addresses
AFS prefers. Each write makes a new copy of the list and frees the old one
with kfree_rcu(). The writers take the inode lock to exclude each other,
but every open of a file in /proc/net gets a new inode. Two writers that
opened the file separately hold two different locks.

Both can then read the same old list. One of the two updates is lost and
the old list is freed twice, which can crash the kernel:

  BUG: KASAN: double-free in kvfree_call_rcu
  Call Trace:
   kvfree_call_rcu
   afs_proc_addr_prefs_write
   proc_simple_write
   proc_reg_write_iter

Use a mutex in struct afs_net, next to the list, so that all writers in a
network namespace take the same lock.

Reading the file works as before. It uses RCU and not the inode lock.

Tested with User Mode Linux and KASAN. With two writers adding 100 entries
each, some entries were lost in all 20 rounds before, and now none are.
The double free is gone, and lockdep reports nothing.

An AI assistant (Claude) was used to help find and fix this. I reviewed
the patch myself.

Fixes: f94f70d39cc2 ("afs: Provide a way to configure address priorities")
Cc: stable@vger.kernel.org
Signed-off-by: Asterios Panoras <asteriosp98721@gmail.com>
---
I can share the test program privately.

afs_proc_rootcell_write() takes the inode lock in the same way. I found no
memory bug there by reading the code, so this patch does not change it.

 fs/afs/addr_prefs.c | 6 +++---
 fs/afs/internal.h   | 1 +
 fs/afs/main.c       | 1 +
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/afs/addr_prefs.c b/fs/afs/addr_prefs.c
index e8c0640f1..715f93bd2 100644
--- a/fs/afs/addr_prefs.c
+++ b/fs/afs/addr_prefs.c
@@ -385,11 +385,11 @@ int afs_proc_addr_prefs_write(struct file *file, char *buf, size_t size)
 	char *argv[5];
 	int ret, argc, max_prefs;
 
-	inode_lock(file_inode(file));
+	mutex_lock(&net->address_prefs_lock);
 
 	/* Allocate a candidate new list and initialise it from the old. */
 	old = rcu_dereference_protected(net->address_prefs,
-					lockdep_is_held(&file_inode(file)->i_rwsem));
+					lockdep_is_held(&net->address_prefs_lock));
 
 	if (old)
 		max_prefs = old->nr + 1;
@@ -440,7 +440,7 @@ int afs_proc_addr_prefs_write(struct file *file, char *buf, size_t size)
 
 done:
 	kfree(preflist);
-	inode_unlock(file_inode(file));
+	mutex_unlock(&net->address_prefs_lock);
 	_leave(" = %d", ret);
 	return ret;
 
diff --git a/fs/afs/internal.h b/fs/afs/internal.h
index 2a8b029b4..833deb14f 100644
--- a/fs/afs/internal.h
+++ b/fs/afs/internal.h
@@ -324,6 +324,7 @@ struct afs_net {
 	struct afs_sysnames	*sysnames;
 	rwlock_t		sysnames_lock;
 	struct afs_addr_preference_list __rcu *address_prefs;
+	struct mutex		address_prefs_lock; /* For writing address_prefs */
 	u16			address_pref_version;
 
 	/* Statistics counters */
diff --git a/fs/afs/main.c b/fs/afs/main.c
index b12725f1d..85b37abc2 100644
--- a/fs/afs/main.c
+++ b/fs/afs/main.c
@@ -101,6 +101,7 @@ static int __net_init afs_net_init(struct net *net_ns)
 	refcount_set(&sysnames->usage, 1);
 	net->sysnames = sysnames;
 	rwlock_init(&net->sysnames_lock);
+	mutex_init(&net->address_prefs_lock);
 
 	/* Register the /proc stuff */
 	ret = afs_proc_init(net);

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

