Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966595;
	b=vlehCXR41SeRM2hBL8sc/QfShMbaL+NVqw83znDdtlcrdOXrT5uLiAJZyA5Vvo3EcIf+
	 v3SJje09G8/berSo6bUCFvOkH9eTOJLNhz6axIL2x/ZrxCX5/j1oyw9vwPNAxaW7T4xU/
	 vPwoxiA9e3h7ugdao4P/CN62gI7/B46n1p/RbZKsqU0KeDK9rBmHuoM0zlmcnJ1sWmSrO
	 J3XUHSHOXyQnSxM3ClYsco+bsPaiFRQeXp6GHEurTHVt5KcJXaiCIQXq6mH7lc2h+kxmR
	 MJbqOwRaQetKlsjZSkd//pp5LX0e/xDGrd1HQZ9zNu5WcI5voecmiO67oX/vFfgY4qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966595;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:Subject;
	bh=eNmvKgbA1s2cdz7q4X3OcZRxMAkOT6ciUVk2/4Q8ur4=;
	b=Kz8KE5zz6YDRx8pInIOnFYVCl94pRrxDkDmGyYYm14G7i7mDMvOMhAfhcpTR+8/1TPWm
	 CRFYyVhXYU4bTIK00wpOqbg49T6sdzU2wTImEfh+/oE8UO5cxdc5Fjf0paAio4MFFEvsd
	 QRO+qv/dee7JGFQ2kWE+YXsuTC2b5sZdbMcCvPqRyPgyQNd5EdDXhZg58zJ9ANRkPtcPz
	 u2V3uwEBxZ0dIAYMzEybrDaZBV4eTtGoFn6AY8F5WIwWCHJuULKgMAf9qsckMoe3wG6Ob
	 XbfZ8AexQ8jmLQpJ/gFEjZB6QnGxkVklckURVsSfZi5kmwaHptpP7Tk90vcQ2PCXD8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yhdOaQBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B9A606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 05:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yhdOaQBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59211F00A06;
	Fri, 11 Dec 2026 05:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796966594;
	bh=eNmvKgbA1s2cdz7q4X3OcZRxMAkOT6ciUVk2/4Q8ur4=;
	h=Date:To:Cc:From:Subject;
	b=yhdOaQBbY/JNMOOpPgkkCp593we2PdqYnnkRc7RXkLRF20xmY7kjqLod4iCMOnK76
	 eKKfhFtbVJV3IlVX6DBV8fxZlyMOBIW4R7p+l1Viz2IjFRFrQLslAmbuEgaZKePCIm
	 53QELeye0mm8L6NduFBDTzWJL+3x5ef1IYZ2V6EQ=
Date: Thu, 10 Dec 2026 21:23:13 -0800
To: Tejun Heo <tj@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-fsdevel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 Shakeel Butt <shakeel.butt@linux.dev>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>
Subject: [PATCH] kernfs: fix a race on the count of mmapped files
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

kernfs can leave a file mapped after the file has been removed.  A
process which has mmapped a sysfs binary attribute keeps access to the
memory behind it after the driver has removed the attribute, where it
should get SIGBUS.  The same race can also fire the WARN_ON_ONCE() at
the end of kernfs_drain_open_files().

It is unlikely to be hit: two processes have to mmap or close the same
file at the same moment, and the window is a few instructions wide.  I
know of no report from the field.  KCSAN reports the race.  With a delay
added in the window, the mapping stayed readable after removal in 20
attempts out of 20, and the other ordering fired the WARN_ON_ONCE().
With this patch the same tests get SIGBUS and no warning.

The cause: kernfs_open_node->nr_mmapped counts the mmapped open files of
a node, and kernfs_should_drain_open_files() uses it to decide whether a
node which is being removed has anything to unmap.  kernfs_fop_mmap()
increments it holding only that file's of->mutex, while close and drain
decrement it under the hashed open file mutex.  These are plain
increments and decrements under different locks, so an update can be
lost.  A lost increment leaves the count at zero with a file still
mapped, and removal skips the unmap.  A lost decrement leaves it above
zero forever, and the drain finds nothing to do and warns.

Make the count atomic.  Taking the open file mutex in kernfs_fop_mmap()
would also do, but that nests it inside of->mutex and mmap_lock, which
nothing does today.

Fixes: bdb2fd7fc56e ("kernfs: Skip kernfs_drain_open_files() more aggressively")Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 fs/kernfs/file.c |   13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

--- a/fs/kernfs/file.c~kernfs-fix-a-race-on-the-count-of-mmapped-files
+++ a/fs/kernfs/file.c
@@ -23,7 +23,8 @@ struct kernfs_open_node {
 	atomic_t		event;
 	wait_queue_head_t	poll;
 	struct list_head	files; /* goes through kernfs_open_file.list */
-	unsigned int		nr_mmapped;
+	/* incremented by mmap, which does not hold the open file mutex */
+	atomic_t		nr_mmapped;
 	unsigned int		nr_to_release;
 };
 
@@ -502,7 +503,7 @@ static int kernfs_fop_mmap(struct file *
 	rc = 0;
 	if (!of->mmapped) {
 		of->mmapped = true;
-		of_on(of)->nr_mmapped++;
+		atomic_inc(&of_on(of)->nr_mmapped);
 		of->vm_ops = vma->vm_ops;
 	}
 	vma->vm_ops = &kernfs_vm_ops;
@@ -608,7 +609,7 @@ static void kernfs_unlink_open_file(stru
 				on->nr_to_release--;
 		}
 		if (of->mmapped)
-			on->nr_mmapped--;
+			atomic_dec(&on->nr_mmapped);
 		list_del(&of->list);
 	}
 
@@ -815,7 +816,7 @@ bool kernfs_should_drain_open_files(stru
 
 	rcu_read_lock();
 	on = rcu_dereference(kn->attr.open);
-	ret = on && (on->nr_mmapped || on->nr_to_release);
+	ret = on && (atomic_read(&on->nr_mmapped) || on->nr_to_release);
 	rcu_read_unlock();
 
 	return ret;
@@ -840,14 +841,14 @@ void kernfs_drain_open_files(struct kern
 		if (of->mmapped) {
 			unmap_mapping_range(inode->i_mapping, 0, 0, 1);
 			of->mmapped = false;
-			on->nr_mmapped--;
+			atomic_dec(&on->nr_mmapped);
 		}
 
 		if (kn->flags & KERNFS_HAS_RELEASE)
 			kernfs_release_file(kn, of);
 	}
 
-	WARN_ON_ONCE(on->nr_mmapped || on->nr_to_release);
+	WARN_ON_ONCE(atomic_read(&on->nr_mmapped) || on->nr_to_release);
 	mutex_unlock(mutex);
 }
 
_
