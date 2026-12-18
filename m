Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614436;
	b=Nqzzzd1FidfcOXWrQpuZt6eLbGdk85OjFuT0DuRvrBc6o5iSDbNg/PedmoyvQUBbD6Qj
	 fotoQVtKRSq2YhXL3bbY5JCNAmg7w3JjKvWkf9U1NDYWsNPj+4dYM7mrwvaBsvj2F2Cwu
	 Y+nTzxIJzrJKaEgoYGxT+ByvC8tYlZnRmGIaTrL4V7kVtDDIVY0lduv9JTF6MKFc8DI04
	 I/spOsvnheB5TCFuO868x+O0N8wrVJnt2JHrjVI+c4C5Pslv5HlpA7hVQVTbAkA1cYbyb
	 vebZ67isrOm2VuxCGEGLl45zwqBzOUQSBSOQ7BZL1lPRdy8d1TbFwBrztiMauzx3mcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=c0ub1Q/bikW2QgVmLrcUBswQ/uVg4Il5ca5MEDginbk=;
	b=5W/aNZZoQsSfboeso+Z5eWky/KxTiZDs2l213/xZ8M/REYhpHl0I9hPJccf+5EWUt5RE
	 jDClXU8dd+XaYQZUaxDj9nH5XQJEMXLo0CgQjO592TdKvK+9QO8+7c/6LvL6A5KdfgvBQ
	 kwZSZz6g9xcW8StqOMwkWIF43JmVLezBo/mvk3XqPqJoFIPCTpbTTzqsrbJqopIKCzE8h
	 h58G7fdMEUS0BA4DM/1xjx/2Wz7TS2ydnwOomSIwjjc3rNFhgcwDFPrwhmKzR+JkyqAzo
	 nLYuzxVkU2JmB1KgyzRdqihc6LOqSJtzTEPQ47CbClS1D7Wc3dsVSwJ57YgcFH32XTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKCW0VGS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54B960A2634;
	Fri, 18 Dec 2026 17:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKCW0VGS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58F571F000E4;
	Fri, 18 Dec 2026 17:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614436;
	bh=c0ub1Q/bikW2QgVmLrcUBswQ/uVg4Il5ca5MEDginbk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PKCW0VGStB4bf/6cC+lJS0PVKvhqhLH4seBeVLAsKyhN1hAXUBNnHr8d9/5L/3vuh
	 pRN6HiskeHmymqFSox2tk0G1vrj7GWUyzXY+2yUjqv+0J27qy3vWGjVxDKKiGLkEkx
	 PTTqlqOjxoKjS/2nsCZlTZpq7Uzm/o2HDstqTIKm9DaiM3ZBoI0SYDgNcxX7fWOXze
	 7BTNLA/KGynaY+2FeNBr7jBeyktHtBBoz4mNOFAkhG5JWEh2Yc/UdOidgJwiwSOJIT
	 nC4D//HkLJbNVD4P0aY+YhA4N7VLyDk+vLZ7UPBNybb1S5897yMozLI5MmUOndoTh4
	 4wyOe27uaZ4ag==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 08/21 for v7.5] vfs file
Date: Fri, 18 Dec 2026 18:18:52 +0100
Message-ID: <20261218-vfs-7.5-rc1.file-72db3c9042e4@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218-vfs-v75-0b0253d279f9@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4632; i=brauner@kernel.org; h=from:subject:message-id; bh=k8wZQGl0T6Ieh7FsLSH/n53giriO8kxyxkuTosPKMuo=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsWThpoppbt/iOm+TOfeOACH4tTBJd5NK/oq /FT10Dyr+GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrFgAKCRCOsFbVPuyx LRMREADGm7zucl0tQgyNprn4PzW5nKf+yFC6A5GkooM25m8vVjlRX6RosXt45b6/pDINNJjEbYj KBwNjYPCWBREdeJsIX/iVjlTQMpzVWvB6oaFZLEotDKjPXb8i/QXApFEiGoVFqfXsdIsq8ekZ6d Nytt2puaExGwzqormtBS7cgEak8TdWHkYVIlwUC+SGEf22oizfiwMbkjzAVc/OB1jOXhv49KrwA ydlyuH15gHHbyTWw1Q/E7wlLfiDNAbMZB+sgwwav7TmV+mpsRNyTSXpn0cOZ7RIQRca9l68LjYE JrE1ZqiXYJezoGTcDrcRDc/tOMMcBfmscVF34xBGtWCVhyWHCqdPUWm1f/vG4RGJAENloN8Zz6J IRx4u5c3YJfDINdc2lJyVfvIkln0hUAWrOb2/u8zVuCiedNVn8FGRrphzjEH75WjckmktFrpfZY xPhSHahIxDq4P8upOiBloVmxbphCJAvbrgJfdO0WcuZcGtmMaZBjkPzViNIQyZefCqwiolJBgII fPJJCu67t8IBzmK6h/E2zAmgkYYZ4NJWaLcCEQpSSYXJOSvfnW33FaoO9xwqlJr1zTi92iPDSZJ Lob+eTZCPBnzafkN9U4nsVaFF7Ik6jie2NlITU0NAVK1mCCMHWaLoex8I711YiCLgcJMI/QDT6Y e6zMVujVFq
 tWJjg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains a fix and some documentation for the ordering of the
lockless file lookup against struct file's reference count. I went
through file_ref and its lockless users with a TLA+ model and LKMM
litmus tests. The protocol itself is fine but there are a few minor
things:

- Currently, __fget_files_rcu() loads the file pointer, takes a
  reference with file_ref_get(), reloads the pointer and compares the
  two. If they match it returns the pointer of the first load. Because
  of SLAB_TYPESAFE_BY_RCU the file can be closed, freed and reallocated
  in between and if another thread of the same process reopens the same
  descriptor the reload sees the same pointer again. But nothing makes
  the later loads depend on the reload and on arm64 and power the caller
  can read f_mode and f_op of the previous lifetime of the file.

  So we need to compare against a copy the compiler can't see through
  and use the pointer from the reload afterwards just like we already do
  in __get_file_rcu(). The dependency got lost in an earlier commit.

- Use acquire ordering in file_ref_get(). It was fully ordered but the
  lookup only needs the reload of the pointer to be ordered after the
  increment. That's a nop change for x86 and an improvement for arm64
  and power.

- Document why file_ref_put() needs to stay fully ordered. In
  __fput_sync() and fput_close_sync() the file is freed right after the
  decrement and another CPU can get it from the slab right away. A
  release would only order the stores the closer made before its put
  before the decrement, not before the file is handed out again.

- Add LKMM litmus tests for all of this under
  Documentation/litmus-tests/fs/ and update the section on the lockless
  file lookup in Documentation/filesystems/files.rst.

Performance-wise this doesn't matter.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

No known conflicts.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.file

for you to fetch changes up to a40de5f736eedf335823468b66a9ea1ffdbac164:

  Merge patch series "file: fix and document ordering for lockless fd lookup wrt to file_ref" (2026-11-06 10:43:02 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.file

Please consider pulling these changes from the signed vfs-7.5-rc1.file tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (6):
      file: depend on the reloaded pointer in __fget_files_rcu()
      file_ref: use acquire ordering in file_ref_get()
      file_ref: document why file_ref_put() stays fully ordered
      Documentation/litmus-tests: add the file reference count tests
      Documentation: update the lock-free file lookup in files.rst
      Merge patch series "file: fix and document ordering for lockless fd lookup wrt to file_ref"

 Documentation/filesystems/files.rst                | 48 +++++++++-----
 Documentation/litmus-tests/README                  | 57 ++++++++++++++++
 .../fs/file-ref-get-acquire-recheck.litmus         | 66 +++++++++++++++++++
 .../fs/file-ref-get-relaxed-recheck.litmus         | 50 ++++++++++++++
 .../fs/file-ref-put-full-handoff.litmus            | 76 ++++++++++++++++++++++
 .../fs/file-ref-put-release-handoff.litmus         | 66 +++++++++++++++++++
 .../fs/file-ref-reload-dep-field.litmus            | 74 +++++++++++++++++++++
 .../fs/file-ref-reload-nodep-field.litmus          | 59 +++++++++++++++++
 fs/file.c                                          | 42 +++++++++---
 include/linux/file_ref.h                           | 21 +++++-
 10 files changed, 528 insertions(+), 31 deletions(-)
 create mode 100644 Documentation/litmus-tests/fs/file-ref-get-acquire-recheck.litmus
 create mode 100644 Documentation/litmus-tests/fs/file-ref-get-relaxed-recheck.litmus
 create mode 100644 Documentation/litmus-tests/fs/file-ref-put-full-handoff.litmus
 create mode 100644 Documentation/litmus-tests/fs/file-ref-put-release-handoff.litmus
 create mode 100644 Documentation/litmus-tests/fs/file-ref-reload-dep-field.litmus
 create mode 100644 Documentation/litmus-tests/fs/file-ref-reload-nodep-field.litmus
