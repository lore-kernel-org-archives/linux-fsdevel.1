Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322373;
	b=yLIj6Atncf3CVtYaDO6EHDmm42ZnamsZ3Jd913uOTfxAJOqDzJvKWSzZxGxquxr1KhEv
	 X1AdQRNrtFv/pxKwSiWEXrCyBMjS9KBGO95fx6rSZa1vpUCtnQBBT6yvI8yefkXjHEymL
	 niO2W2dTzFwuTdkTsoxaSwSRr9gRrFnnKTRLyosp38PqsGQgoGspprI7xUTQSBI0Pldpf
	 wN8lgf5Jv8cHZh6mzDCFn/iVHL+dpVUA5foPIBLnN84kYoHNGCZ9WRINqhP++IKcH4YCt
	 laMx6JxkzGm+yUWr4yKEmlbhRIfqeEXtni0tAUqpJplNf7nxUNBdsp83Fca6kPu1WJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kjJ03/eey3mFcePumB3HGbPKumWcqNiiLDSHCiiOtYI=;
	b=z7XgC3lDPLFY9X4O9j0o0TRXR+oypNqb61jinlorQe+idFS3KUXtoYMwq5Cd+jegjOeN
	 Ghc5vkG3vtWXDzLEo6iBCAPa0qCs7aiVyaMsRLq/DVbOKNwPJtV4UfukcCgEVb5DH7jVa
	 UciuLiw2HoUaIY48kQb7E4IrwBdp5vdALDeeOfWiPJZYazu/hYS4tXyOOViSzzUw3bd0s
	 QnL9A94Gc2vg/Nl3b0umgtsYJABalVNrYjCNFYyTaLyIgf2O1xan5WgOhapSfVgfAA6nd
	 ms7aShjYakl8LMSc9d891q1YIICyuk0d5DzgG7HgJJnVF1UtOk86Qvom8NnIOofccHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNQcXduD;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE3F60A3807
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 08:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE3F60A3807
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNQcXduD
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a285505cdso16097eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322372; x=1797927172; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kjJ03/eey3mFcePumB3HGbPKumWcqNiiLDSHCiiOtYI=;
        b=aNQcXduDUDcxW1YM0FuGc0RdrAYsBRW+Xn7C+y870oXybJ5RIA6JFvZrisol8g+O5x
         X1qQw4axdg/uoR/qaNxU7povOygNEIWnZSykpPcA863FXZ4V4JA99oDZwk7Qgbl9X/a9
         fHsinPG06pgnxmy1yOC7T8aYxjFH9R46O2V4b5eFC4c0e7SSRO65EpEXXtmJjsezxAJd
         iZziXlrwpTCHyVKjUpICtsiXU3ZiUPC6RBWXIqpsz86JveSh31mDfXI00miSvxIs9qY3
         cA9nHSt2dtFHPhm91uzE22iDkBRESbpZy+BAHuAy/VB9/nuEL+F9hFjkRnCRvVZjtTqb
         DmmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322372; x=1797927172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kjJ03/eey3mFcePumB3HGbPKumWcqNiiLDSHCiiOtYI=;
        b=VppA8UclVdlIxHgoXPFa5fX1iK6G4eX5sRH5Y1pwvAHLn2XGu75SSTLPzziEwm9Mcu
         7J2PLAWZPr6tGf2fZ2IPgIWnP9E5u57tnvBhUa/ktnWNIPl8V5uFXqEaXmjLlma+4Srz
         7YDL4ZSTSIN0Zze42fpBmIh/D5SKxwXODIEOZvq93HoAXc4g4raR5rW8dROUa90DStgk
         k42qmtgiOapr+j+ybVoeyJSDZQURdYJnjphtnD/j0DJn5iGyp/taRDWZUiI3J5TV+jO/
         D1tiDIcr5ydOrGsLyStyPhyRC9JrpPt52c970gJtLVyMNS36E+rmUyYUYhmH15kth7Q0
         VCNg==
X-Forwarded-Encrypted: i=1; AL+hErGCf4nF/KzTaAg315rZtoDAScl0U/TSE+YZGycKFQUP0LLpdR3YoFciiDkkjn5GCUBchItYhg8gAQsa3C7s@vger.kernel.org
X-Gm-Message-State: AB4q+uFVDJSquQqtEMnjO1Qizu50wegr9CKKZGa7ImKBsqAEbW2uFCpu
	TsHV7NFWP6uRqyevCsRMPFpHkaiYUNxX4P+QDVl+YdU4Ju5PsC7H757+
X-Gm-Gg: AZFdTZfbSW7cFvevsU8+2eyJaBQwh+SgFtlz6ilwNWeHOUm0moxCtrobEWfbnjcpsrc
	27qsiVSr+12DWzYWk3oi1LZ8bNGZhMMKOk9hxrbooY2XQkkFfIAdbzWMQKSkA5T7Eer2JB/bLkA
	rX9eobzJ9nOyx10saIM69G6TBKKUuGZivot0UvYhq/GhdBWItA6Yvb6aoNt/mRV7UvPAS4rA6Wi
	BbOAJwlr4FfHmTS+oZQBRye7a2C7/dBPbxxLeTXnMLLz1SnR9FcCgbJKFRD84uQ6MMP08rYjMkF
	ohvMBTHkoURLFDiKERR3Vm8rnJcOfD0OBhtfaolRXvoWQtwZMjxG/mPkRrrJ2Kk6WlycBVTRxqB
	lWZAwD8Eg1d3RXWYGdeUT6a9yBAywv/ZSxkzpdLNv8mBk4hquK1/FEp/dAzcDv9tnIxpw34Gh01
	/mrnEcbqcWYKN4CZSRV10GdgrnO7/gqD3FWon1GQBsWvUcxZopLFnvkqSzpqKxhn/5VlfuuoqpE
	eMtaFDvnvJRuarWVnKHxsWGlPlvHbygoX9HS+cxyeS75LyOtd0/P0Pn/TS8za0BkDTW0JfqQm4S
	JGdbAsQbG0cz861ySyKaYJYyDhWBJvycA1BsjgVQtohuq+sP78uEIsHe6es9nhzAyGByqF7m5VT
	WfWIcaeRB6zJDZidVBZ37zENVi16zbBowW8bPatB8QsKHrhLgzKyg9E4iovo=
X-Received: by 2002:a05:7300:8b14:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a4653591dmr832575eec.15.1797322372393;
        Tue, 15 Dec 2026 00:12:52 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:52 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v5 6/9] filelock: add inode_set_generation() helper
Date: Tue, 15 Dec 2026 08:12:28 +0000
Message-ID: <20261215081231.96219-7-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

On ext2, and on ext4 without metadata_csum, a file owner can change
i_generation with FS_IOC_SETVERSION. Since the shared bloom filter
includes the generation in its key, changing it after a recall lets the
owner request a new delegation while a VFS operation is still waiting.

Add inode_set_generation() for filesystems that let userspace set
i_generation. The callers hold i_rwsem, excluding a concurrent
delegation grant; the helper holds flc_lock to serialize the change with
removal of a breaking lease. If the old key is blocked, add the new key
as well. A real generation change starts the 30 to 60 seconds again for
that inode; setting the same value does not. ext2 and ext4 will use it
for FS_IOC_SETVERSION.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 30 ++++++++++++++++++++++++++++++
 include/linux/filelock.h |  6 ++++++
 2 files changed, 36 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 8faeeb3f0695..6675aae2c105 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1614,6 +1614,36 @@ void block_delegations(u32 hash)
 }
 EXPORT_SYMBOL_GPL(block_delegations);
 
+/**
+ * inode_set_generation - change the generation of an inode
+ * @inode: inode to change
+ * @generation: new generation
+ *
+ * Filesystems that let userspace set i_generation should use this, so that
+ * an inode blocked from new delegations stays blocked under its new
+ * generation. The caller must hold the inode lock.
+ */
+void inode_set_generation(struct inode *inode, u32 generation)
+{
+	struct file_lock_context *ctx = locks_inode_context(inode);
+	u32 hash;
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+	if (inode->i_generation == generation)
+		return;
+	if (!ctx) {
+		inode->i_generation = generation;
+		return;
+	}
+	spin_lock(&ctx->flc_lock);
+	hash = delegation_hash(inode);
+	inode->i_generation = generation;
+	if (delegation_hash_blocked(hash))
+		block_delegations(delegation_hash(inode));
+	spin_unlock(&ctx->flc_lock);
+}
+EXPORT_SYMBOL_GPL(inode_set_generation);
+
 static void lease_clear_pending(struct file_lease *fl, int arg)
 {
 	switch (arg) {
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 4e180337541d..2bf507abc03f 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -237,6 +237,7 @@ int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
 bool delegation_blocked(struct inode *inode);
 void block_delegations(u32 hash);
+void inode_set_generation(struct inode *inode, u32 generation);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
 struct notifier_block;
@@ -453,6 +454,11 @@ static inline void block_delegations(u32 hash)
 {
 }
 
+static inline void inode_set_generation(struct inode *inode, u32 generation)
+{
+	inode->i_generation = generation;
+}
+
 struct files_struct;
 static inline void show_fd_locks(struct seq_file *f,
 			struct file *filp, struct files_struct *files) {}
-- 
2.43.0

