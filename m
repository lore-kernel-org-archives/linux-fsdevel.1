Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892159;
	b=BdfsfHoiY1sQZRK6pnoXAZecuRJM7mhZVuwIA7SLwy90kykkMZxFHVZl0nW6n8tXAHU4
	 ZFA8eU7HtPhUl5Ldsr5ftPbGAw5sJahHlvtxpZIopFbHZgscyznJbNq49beaBTk6cDYTX
	 raaUuIo/NkjKbhz8X1S201QIARopx7YDiaT3eRoDQzOmT88Pl2e/sr91C3oBqVzpA7pd6
	 G/uZaOy5Ri8RwPkgEiWiAoJgac4de8W53kVC6cjYvojOayP6j0KpAf3BKoVsgrrOxTaHV
	 f9N7hM/mwRaUaKhlubzllU7RvPv17DDtwM+5/BO99WmVGIV4GIpRftLZdbKSPQeS2Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892159;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=alj3Cca4Dnc35Br3pokCtwOJJOt2DCeHvrkUKpybD6c=;
	b=QClYioRF0TB16YR4P6C4bqKNkOX7OAaztbi/7+Bx9/ma6+Je7sK5gb8AvOZ5igWjjow1
	 EvYHsDAOimK3VR9asHKdWLA8Kxw/0hhrARJelNIG9wUq6rEVraaDlDp6HydC5bqoNw3ml
	 2p5Z9JaOQ1sCdpfvk67LbgJrko/S8xstDAtqtosH3//cxMhuYS7f/ea1ob1/BR2Hh6PVG
	 y/B2uj24lNeuQ998VXwKEVkYvcZGkBqcwixnUyJPwpZPthL/kdQ42jPx/4T2Q+WCzfnFL
	 dy7TUsUXgvLAt9aXLD9JHsc5pZc2szwm7SSwOEsHzQ4/EVPX+/BsIUqlWOML09GPdjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWc9DWgh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADE1606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWc9DWgh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480391F000DA;
	Mon, 21 Dec 2026 22:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892159;
	bh=alj3Cca4Dnc35Br3pokCtwOJJOt2DCeHvrkUKpybD6c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZWc9DWghI1D//cWQ4pH+eBRlKgjyqd/tUQ5wKfnzyU9IW31MmjmnjMWx9Yi00OZqX
	 otEvRwG8O+DsulxM62Vun2ELGqpBs5HiEm8wiCnnqRMcYNSWlW8rSsT5CQrzdZ9TdD
	 9+U2OSlfl4XMKxmxy+hl7wg6uMBqbTToNNZEp5aTNhQmhNoOA3ppmtP9qHIGL7O95P
	 +eqZtM8bQyb96HOBkF8eqnAieTEVN0K/rJF1ROMe+9miWoTltpbDxdiiqKGSHvnOhg
	 yAHd9XhWYg/VOxekc0HEjDPyjZ+pxRynCrvImMEmsZPbiIYqAocCPW+O+r93fc4Oa/
	 4Fj4JVbVpXyXQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:28 +0100
Subject: [PATCH RFC 09/30] nfs: store the directory verifier in d_fsdata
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
Message-Id: <20261221-work-dentry-atomic-v1-9-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=14756; i=brauner@kernel.org;
 h=from:subject:message-id; bh=IzCLJxYQNKpHs9EsTshMv9P84RMuf7v1hwvkCDk9/MQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKaf4eGWKxhwMbNVRfYyoN2vV7NafgVrBcd2fk
 nPvGDWmJHyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn+AAKCRCOsFbVPuyx
 LZU3EACbiCQFr2u2Gz9IR5jx5nW9Li6d0Ky4q7pdvimWQ/xdreb5kpW/UBsy9sWFAKKPime1QwH
 sQ3Y137+99tP/wDFd0mnPHBm0fWdl3qkC1CYyLncziQHrq3WMhrP3zG/b8jFn+aQk9eBNJe96Ki
 tUQJAaptvGV0D3jEITp3Kxv8TVBNRIEuxV6noSmdx5m1AMSkyEMr9kt8iZZdAZGKJUyPPAK8WZy
 Gx4zsVNLqu0UPIWeo9ZbISj2n+EDbYHOsRIxRDWYeqZMIeo/cW/myrGQN+CbyMaAjHxbUZUHCG6
 POFjY07jksF+UIK4U4lbmCGO/p8Coq5t2ibfHrBGFh4WJW+KvUKK2i1Xmktjhqr15Pq4Pz3cZ7z
 4DntvWSRr6J9hXpOwO97EKOmrjpDTCvz1mL2okdffTnFTyW81DJOBJCPQl0alz0jHZWtX3rQi1c
 jIO8TMXQAXQIdQk74Ggvm7wQG1AgyNwcTGjczlraJL4qp73/HPfw9uggwDFOHFOFJU7PH+9N1Dn
 ZpXHj/qpoej+QFnBlkE7SePsEU33bSytxkk4UScCRisJwglEPAbt3C8z9VacmpIN4D2AvUIVdAM
 4S5Ggd7GVbVutcS9xmgS/rZBv3lz72cz7NvHhPNTd/U0jMc6ETJr2XfiITH0O9fnzKPfvwoZYAC
 nRtNocZHFfyPPYQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The verifier of a dentry is the change cookie its parent directory had
when the dentry was last checked. It is kept in d_time. NFS is the last
filesystem that needs both fields. For everyone else d_time is 8 bytes
in every dentry that they don't use.

Move the verifier into d_fsdata and let it share the word with the two
pointers. Bit one of the word tells them apart. A verifier never has it.
It is only stored if it equals the cookie of the parent directory which
moves in steps of four and a root doesn't get one. A pointer from the
allocator never has it either so we set it in every pointer we store.
This allows us to remove d_time from struct dentry.

Nearly all dentries have neither a devname nor sillyrename data and for
them nothing changes. The verifier is read with one load from the same
cacheline as before and nothing is allocated. The other two work like
this:

(1) A root dentry has no parent directory and so no verifier. It keeps
    its devname in d_fsdata as before. If a lookup splices the root
    into a tree the devname isn't needed anymore. We used to leave it
    in place until the dentry was sillyrenamed or released. Now the
    first verifier that is set replaces it.

(2) A sillyrenamed dentry keeps its verifier in struct nfs_unlinkdata
    for as long as that is attached to the dentry.

A reader that finds a pointer takes d_lock to see what it points to.
d_fsdata only changes with d_lock held.

Note that d_fsdata is initialized when a dentry is allocated and d_time
isn't. If nfs_set_verifier_locked() refuses to store a verifier in a
new dentry because the directory changed during the lookup then d_time
is whatever the last user of the slab object left in there.

The next revalidation looks at bit zero of that first. If it is set the
dentry counts as delegated and is trusted without looking at the
directory. So a name can keep pointing to the wrong inode until the
directory changes again. This is the bug that is reported in [1].

Now a verifier that was never set is zero. Bit zero isn't set and zero
can't match because the cookie has been bumped by then. The name is
looked up again.

[1]: https://lore.kernel.org/r/20261213124433.1477416-1-dan.aloni@vastdata.com

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/nfs/dir.c            | 119 ++++++++++++++++++++++++++++++++++++++----------
 fs/nfs/internal.h       |  63 ++++++++++++++++++++++---
 fs/nfs/unlink.c         |  22 ++++++---
 include/linux/nfs_xdr.h |   2 +
 4 files changed, 170 insertions(+), 36 deletions(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index fda241b7848d..4729e68ec4b9 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1404,37 +1404,91 @@ static void nfs_set_verifier_delegated(unsigned long *verf)
 	*verf |= NFS_VERF_DELEGATED;
 }
 
-#if IS_ENABLED(CONFIG_NFS_V4)
-static void nfs_unset_verifier_delegated(unsigned long *verf)
+static bool nfs_test_verifier_delegated(unsigned long verf)
 {
-	*verf &= ~NFS_VERF_DELEGATED;
+	return verf & NFS_VERF_DELEGATED;
 }
-#endif /* IS_ENABLED(CONFIG_NFS_V4) */
 
-static bool nfs_test_verifier_delegated(unsigned long verf)
+/*
+ * ->d_fsdata didn't hold the verifier but a pointer. Take ->d_lock to find
+ * out what it points to. See the comment for NFS_FSDATA_PTR.
+ */
+static noinline unsigned long
+nfs_dentry_verifier_slowpath(struct dentry *dentry)
 {
-	return verf & NFS_VERF_DELEGATED;
+	unsigned long verf;
+
+	spin_lock(&dentry->d_lock);
+	verf = (unsigned long)dentry->d_fsdata;
+	if (verf & NFS_FSDATA_PTR) {
+		if (dentry->d_flags & DCACHE_NFSFS_RENAMED)
+			verf = nfs_dentry_unlinkdata(dentry)->verf;
+		else
+			verf = NFS_VERF_NONE;
+	}
+	spin_unlock(&dentry->d_lock);
+	return verf;
+}
+
+/*
+ * Return the verifier of @dentry. This may be called without any locks held
+ * and from RCU-walk. It must not be called with ->d_lock held.
+ */
+static inline unsigned long nfs_dentry_verifier(struct dentry *dentry)
+{
+	unsigned long verf = (unsigned long)READ_ONCE(dentry->d_fsdata);
+
+	if (unlikely(verf & NFS_FSDATA_PTR))
+		return nfs_dentry_verifier_slowpath(dentry);
+	return verf;
 }
 
+#if IS_ENABLED(CONFIG_NFS_V4)
+static void nfs_unset_verifier_delegated(struct dentry *dentry)
+{
+	unsigned long verf = (unsigned long)dentry->d_fsdata;
+
+	lockdep_assert_held(&dentry->d_lock);
+	if (!(verf & NFS_FSDATA_PTR))
+		WRITE_ONCE(dentry->d_fsdata,
+			   (void *)(verf & ~NFS_VERF_DELEGATED));
+	else if (dentry->d_flags & DCACHE_NFSFS_RENAMED)
+		nfs_dentry_unlinkdata(dentry)->verf &= ~NFS_VERF_DELEGATED;
+}
+#endif /* IS_ENABLED(CONFIG_NFS_V4) */
+
 static bool nfs_verifier_is_delegated(struct dentry *dentry)
 {
-	return nfs_test_verifier_delegated(dentry->d_time);
+	return nfs_test_verifier_delegated(nfs_dentry_verifier(dentry));
 }
 
-static void nfs_set_verifier_locked(struct dentry *dentry, unsigned long verf)
+/*
+ * If the verifier replaced the devname of a former root dentry the devname
+ * is returned. The caller has to free it after dropping ->d_lock.
+ */
+static void *nfs_set_verifier_locked(struct dentry *dentry, unsigned long verf)
 {
 	struct inode *inode = d_inode(dentry);
 	struct inode *dir = d_inode_rcu(dentry->d_parent);
+	void *devname_garbage = NULL;
 
 	/* A root dentry has no parent directory and thus no verifier. */
 	if (IS_ROOT(dentry))
-		return;
+		return NULL;
 	if (!dir || !nfs_verify_change_attribute(dir, verf))
-		return;
+		return NULL;
 	if (NFS_PROTO(dir)->have_delegation(dir, FMODE_READ, 0) ||
 	    (inode && NFS_PROTO(inode)->have_delegation(inode, FMODE_READ, 0)))
 		nfs_set_verifier_delegated(&verf);
-	dentry->d_time = verf;
+	if (!nfs_fsdata_is_ptr(dentry->d_fsdata)) {
+		WRITE_ONCE(dentry->d_fsdata, (void *)verf);
+	} else if (dentry->d_flags & DCACHE_NFSFS_RENAMED) {
+		nfs_dentry_unlinkdata(dentry)->verf = verf;
+	} else {
+		devname_garbage = nfs_fsdata_to_ptr(dentry->d_fsdata);
+		WRITE_ONCE(dentry->d_fsdata, (void *)verf);
+	}
+	return devname_garbage;
 }
 
 /**
@@ -1449,10 +1503,12 @@ static void nfs_set_verifier_locked(struct dentry *dentry, unsigned long verf)
  */
 void nfs_set_verifier(struct dentry *dentry, unsigned long verf)
 {
+	void *devname_garbage;
 
 	spin_lock(&dentry->d_lock);
-	nfs_set_verifier_locked(dentry, verf);
+	devname_garbage = nfs_set_verifier_locked(dentry, verf);
 	spin_unlock(&dentry->d_lock);
+	kfree(devname_garbage);
 }
 EXPORT_SYMBOL_GPL(nfs_set_verifier);
 
@@ -1467,7 +1523,7 @@ static void nfs_clear_verifier_file(struct inode *inode)
 		dir = d_inode_rcu(alias->d_parent);
 		if (!dir ||
 		    !NFS_PROTO(dir)->have_delegation(dir, FMODE_READ, 0))
-			nfs_unset_verifier_delegated(&alias->d_time);
+			nfs_unset_verifier_delegated(alias);
 		spin_unlock(&alias->d_lock);
 	}
 }
@@ -1484,7 +1540,7 @@ static void nfs_clear_verifier_directory(struct inode *dir)
 		hlist_entry(dir->i_dentry.first, struct dentry, d_alias);
 
 	spin_lock(&this_parent->d_lock);
-	nfs_unset_verifier_delegated(&this_parent->d_time);
+	nfs_unset_verifier_delegated(this_parent);
 	dentry = d_first_child(this_parent);
 	hlist_for_each_entry_from(dentry, d_sib) {
 		if (unlikely(dentry->d_flags & DCACHE_DENTRY_CURSOR))
@@ -1494,7 +1550,7 @@ static void nfs_clear_verifier_directory(struct inode *dir)
 		    NFS_PROTO(inode)->have_delegation(inode, FMODE_READ, 0))
 			continue;
 		spin_lock_nested(&dentry->d_lock, DENTRY_D_LOCK_NESTED);
-		nfs_unset_verifier_delegated(&dentry->d_time);
+		nfs_unset_verifier_delegated(dentry);
 		spin_unlock(&dentry->d_lock);
 	}
 	spin_unlock(&this_parent->d_lock);
@@ -1524,12 +1580,15 @@ void nfs_clear_verifier_delegated(struct inode *inode)
 EXPORT_SYMBOL_GPL(nfs_clear_verifier_delegated);
 #endif /* IS_ENABLED(CONFIG_NFS_V4) */
 
-static int nfs_dentry_verify_change(struct inode *dir, struct dentry *dentry)
+static inline int nfs_dentry_verify_change(struct inode *dir,
+					   struct dentry *dentry)
 {
+	unsigned long verf = nfs_dentry_verifier(dentry);
+
 	if (nfs_server_capable(dir, NFS_CAP_CASE_INSENSITIVE) &&
 	    d_really_is_negative(dentry))
-		return dentry->d_time == inode_peek_iversion_raw(dir);
-	return nfs_verify_change_attribute(dir, dentry->d_time);
+		return verf == inode_peek_iversion_raw(dir);
+	return nfs_verify_change_attribute(dir, verf);
 }
 
 /*
@@ -1960,13 +2019,27 @@ static void nfs_dentry_iput(struct dentry *dentry, struct inode *inode)
 
 static void nfs_d_release(struct dentry *dentry)
 {
-	/* free cached devname value, if it survived that far */
-	if (unlikely(dentry->d_fsdata)) {
-		if (dentry->d_flags & DCACHE_NFSFS_RENAMED)
+	void *devname = NULL;
+
+	if (likely(!nfs_fsdata_is_ptr(READ_ONCE(dentry->d_fsdata))))
+		return;
+
+	/*
+	 * Free cached devname value, if it survived that far. An RCU-walk
+	 * that still sees the dentry may be about to replace it with a
+	 * verifier, see nfs_set_verifier(). So take it out under ->d_lock.
+	 */
+	spin_lock(&dentry->d_lock);
+	if (nfs_fsdata_is_ptr(dentry->d_fsdata)) {
+		if (dentry->d_flags & DCACHE_NFSFS_RENAMED) {
 			WARN_ON(1);
-		else
-			kfree(dentry->d_fsdata);
+		} else {
+			devname = nfs_fsdata_to_ptr(dentry->d_fsdata);
+			WRITE_ONCE(dentry->d_fsdata, (void *)NFS_VERF_NONE);
+		}
 	}
+	spin_unlock(&dentry->d_lock);
+	kfree(devname);
 }
 
 const struct dentry_operations nfs_dentry_operations = {
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 2ea4995d9205..0b4b6f6c49fe 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -821,23 +821,74 @@ static inline void nfs_iput_and_deactive(struct inode *inode)
 #define NFS_VERF_INC		4UL
 
 /*
- * ->d_fsdata of a root dentry is its devname. nfs_path() starts from it.
- * Call with ->d_lock held.
+ * ->d_fsdata of an nfs dentry is one of two things. NFS_FSDATA_PTR tells us
+ * which one. A verifier never has that bit set. It is only stored if it
+ * equals the cookie of the parent directory which moves in steps of
+ * NFS_VERF_INC and a root dentry doesn't get one. A pointer from the
+ * allocator doesn't have it either so we set it in every pointer we store.
+ *
+ * (1) The verifier. A new dentry starts out with zero.
+ *
+ * (2) A pointer with NFS_FSDATA_PTR set in it. It points to
+ *     - the devname of a root dentry. nfs_path() puts it in front of the
+ *       path. A root has no parent directory and thus no verifier. Once the
+ *       dentry has been spliced into a tree the devname is replaced by the
+ *       first verifier.
+ *     - the unlink data of a sillyrenamed dentry (DCACHE_NFSFS_RENAMED). It
+ *       keeps the verifier in nfs_unlinkdata::verf in the meantime.
+ *     - nothing. That is NFS_VERF_NONE, see below.
+ *
+ * ->d_fsdata only changes with ->d_lock held. The verifier may be read
+ * without it, see nfs_dentry_verifier().
+ */
+#define NFS_FSDATA_PTR		2UL
+
+/*
+ * What nfs_dentry_verifier() returns for a dentry that has a pointer in
+ * ->d_fsdata and no verifier. It doesn't match the cookie of any directory.
+ * Stored in ->d_fsdata it is a pointer to nothing.
  */
+#define NFS_VERF_NONE		NFS_FSDATA_PTR
+
+static inline bool nfs_fsdata_is_ptr(const void *fsdata)
+{
+	return (unsigned long)fsdata & NFS_FSDATA_PTR;
+}
+
+static inline void *nfs_fsdata_to_ptr(const void *fsdata)
+{
+	return (void *)((unsigned long)fsdata & ~NFS_FSDATA_PTR);
+}
+
+static inline void *nfs_ptr_to_fsdata(const void *ptr)
+{
+	return (void *)((unsigned long)ptr | NFS_FSDATA_PTR);
+}
+
+/* Call with ->d_lock held. */
 static inline const char *nfs_dentry_devname(const struct dentry *dentry)
 {
-	return dentry->d_fsdata;
+	if (!nfs_fsdata_is_ptr(dentry->d_fsdata) ||
+	    (dentry->d_flags & DCACHE_NFSFS_RENAMED))
+		return NULL;
+	return nfs_fsdata_to_ptr(dentry->d_fsdata);
 }
 
 static inline bool nfs_dentry_set_devname(struct dentry *dentry, char *devname)
 {
-	if (!IS_ROOT(dentry) || dentry->d_fsdata ||
-	    (dentry->d_flags & DCACHE_NFSFS_RENAMED))
+	if (!IS_ROOT(dentry) || nfs_fsdata_is_ptr(dentry->d_fsdata))
 		return false;
-	dentry->d_fsdata = devname;
+	WRITE_ONCE(dentry->d_fsdata, nfs_ptr_to_fsdata(devname));
 	return true;
 }
 
+/* Call with ->d_lock held and DCACHE_NFSFS_RENAMED set. */
+static inline struct nfs_unlinkdata *
+nfs_dentry_unlinkdata(const struct dentry *dentry)
+{
+	return nfs_fsdata_to_ptr(dentry->d_fsdata);
+}
+
 /*
  * Determine the device name as a string
  */
diff --git a/fs/nfs/unlink.c b/fs/nfs/unlink.c
index aaa97de52972..990be892a4fe 100644
--- a/fs/nfs/unlink.c
+++ b/fs/nfs/unlink.c
@@ -75,28 +75,36 @@ static void nfs_async_unlink_release(void *calldata)
 }
 
 /*
- * ->d_fsdata of a sillyrenamed dentry is its unlink data. The old value of
- * ->d_fsdata is returned and the caller has to free it after dropping
- * ->d_lock.
+ * ->d_fsdata of a sillyrenamed dentry points to its unlink data. The
+ * verifier that was stored in ->d_fsdata is moved into the unlink data. If
+ * ->d_fsdata held a pointer instead it is returned and the caller has to
+ * free it after dropping ->d_lock.
  */
 static void *nfs_dentry_attach_unlinkdata(struct dentry *dentry,
 					  struct nfs_unlinkdata *data)
 {
-	void *devname_garbage = dentry->d_fsdata;
+	void *devname_garbage = NULL;
 
 	lockdep_assert_held(&dentry->d_lock);
+	if (nfs_fsdata_is_ptr(dentry->d_fsdata)) {
+		devname_garbage = nfs_fsdata_to_ptr(dentry->d_fsdata);
+		data->verf = NFS_VERF_NONE;
+	} else {
+		data->verf = (unsigned long)dentry->d_fsdata;
+	}
 	dentry->d_flags |= DCACHE_NFSFS_RENAMED;
-	dentry->d_fsdata = data;
+	WRITE_ONCE(dentry->d_fsdata, nfs_ptr_to_fsdata(data));
 	return devname_garbage;
 }
 
+/* Move the verifier back into ->d_fsdata. */
 static struct nfs_unlinkdata *nfs_dentry_detach_unlinkdata(struct dentry *dentry)
 {
-	struct nfs_unlinkdata *data = dentry->d_fsdata;
+	struct nfs_unlinkdata *data = nfs_dentry_unlinkdata(dentry);
 
 	lockdep_assert_held(&dentry->d_lock);
 	dentry->d_flags &= ~DCACHE_NFSFS_RENAMED;
-	dentry->d_fsdata = NULL;
+	WRITE_ONCE(dentry->d_fsdata, (void *)data->verf);
 	return data;
 }
 
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index c0e29b4dfa62..c926630fcee8 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -1755,6 +1755,8 @@ struct nfs_unlinkdata {
 	const struct cred *cred;
 	struct nfs_fattr dir_attr;
 	long timeout;
+	/* the verifier of the sillyrenamed dentry, protected by ->d_lock */
+	unsigned long verf;
 };
 
 struct nfs_renamedata {

-- 
2.53.0

