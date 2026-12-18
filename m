Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614424;
	b=uAoju2KxVLwgEZfXQ45QdG17PFr2KpExOqoLRCWwR6PeBQOAgIvCX44KOcU+8LitKLbN
	 GqNd6qHYy1GxAPdKTTPgixwOl2+S8oNku05ye/8KTuSXGsXWFdCR/XUzUhu+Mv8Fh9QXI
	 zcwjWtJ7/hdN7GTNUJXiOXvyDfLxMGFtHjOShQu+X2kkP9IJU934WE3he71VEOq/o1Zds
	 0QmxVz4VqNe9ft5TM4UJhr4nYoqtAs+YCnyyQyM3gL95TSUV2J6cyg7O2kjxZYVaen1nX
	 s1WiqDV/YScCfW9qTc9AUuOTochctPGxmz2hDxpcRL+fkMaA/wHIb6oJwMNSKcus/HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=6MiICVoOjXbBMUIMxlzvLq2B2XfwCf70B2sh8E9d26o=;
	b=SD/dnuf688IC0xvwyDU4bdYY7XonmXgCgxXKMtTrK+iO5SXF9BFYO0R6FjC7U0j+5Ls2
	 ce9s0SuQVNf9hqVwb8ofS7gb5xaX8gJ3GG3zOxpeOe+jwcjkkP+TsvGHZlvHGpyPJAv8J
	 ISLQbCN2ATj09PHzaZ7eo/sFsyF+lKbGctM3BU0Oe/1jXJs3PxtmYkm1igfGlNnhRW3Ee
	 2chO+jUPQP9QmLSZykPeR6SrwL852M7/OrlIeIFBNAMZbQN3wudKzvavwRXAxlQqzuz16
	 rOH9/VZSzUdxF0wWUs65zC7eHvkp94es8NFiaJWxTQlUSV+Btf78RbTNUze2ER4KsGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DshQykBU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19294606A32D;
	Fri, 18 Dec 2026 17:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DshQykBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999AC1F000DB;
	Fri, 18 Dec 2026 17:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614423;
	bh=6MiICVoOjXbBMUIMxlzvLq2B2XfwCf70B2sh8E9d26o=;
	h=From:To:Cc:Subject:Date;
	b=DshQykBUF4vL45TxS5NotHW/0rQfLIJWYKZ9tSI+B6Ak+6T+joXpGTXCMsc48e0ii
	 D6/ThBi0WahexwjnbeKlvfNPdE3ZupXqabMLw608tJkEicEDMYWomXI2jTyaia/qJ0
	 nmtBzfinR1hc6FpkuX5dlQKSzQ92DzJdfywolEhocYZyt13Oum09jeztRG9c+18EEm
	 D4H7BLkxYvUFsfytrc7P9rC05fqfK54HwFtuZv9FQrXeOlbQAjgaHAeGIZkCEOHjCC
	 fSkNnrDVbltDsztsLJQYc6HK64i6yI5rfFYrWbuHO7fAwwf6sCD9Dj2e/V4OY9hdlk
	 +TQaBf2mVBSag==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 00/21 for v7.5] v7.5
Date: Fri, 18 Dec 2026 18:18:44 +0100
Message-ID: <20261218-vfs-v75-0b0253d279f9@brauner>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4210; i=brauner@kernel.org; h=from:subject:message-id; bh=6MiICVoOjXbBMUIMxlzvLq2B2XfwCf70B2sh8E9d26o=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsI8C9mS5TbiTpHaChJWj88IbglKte9oyiT8 HtuaWiRoPWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrCAAKCRCOsFbVPuyx LfuEEACxGpen+ZtjL4zg7trbLbqeB5N4fBWPmC/MLTdB2xRvarFqLXHa0Z7OGvMWf6Lp+R6JRGb L1D0Om1C6CV05XU6n7s5wUBqqqEo2ZnlTX7URFo2Xab7Ly0KSGwsFw/px9rVAqtu1SI3NnGmURh hdeuyz+0gNt5zOzaONCRS1xx020cTHwFzkrn1Qh0hGf/+3XF5rsDcVLxlDrJVg7nNAtrDJq5X2a qRqZECDIOnUPzPV22SSgsdC48QFffBt5rXwfd2okJrHe7E5Tpnjm4YnylOBKMv3BeikZQXvb4WQ Sqb41vdw1YS7r8qz1X3ELTVSqV1KeIEzbCzWgUlXX+gVjdb2u6TSPP/lIpZnmbPOA5dVij0rKN6 Cg1jteVmS1lpj7gomH8Sub+5k9tYxQNFwim822j5gLtzk8yZBoGUGGvavT2G8ZuOfeW4MronST0 5Z9C+WyuFkk3wRSzsrhEkI+EWaP6ER1yytuXYXiTLXRzci2uBCu+mrlG2saAFaFBO4BWVRfEE5I Q2yNRdLZwL31TGLIm/6ibMcVETUMVBFasw7GtCRdbqoQjoTcGyZmaJk9IR8MYUG9GLoRzleQHgI 391TwLx8pQaTJdBbbNMNUnj28tuOWHydBF9GRMEZq+oEM+4LB3V+epzRYTt3Eiqs0euEk/Owb3n ZIpMIxs12C
 F58UQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

This is the batch of pull requests for the v7.5 merge window!

There are no dependencies on other trees this time. But a few of the
pull requests conflict with each other in trivial ways. I've put them in
the order I'd merge them in and the conflict section of each one says
which earlier pull request it conflicts with. The vfs directory and the
kernfs pull requests also share two kernfs commits.

This cycle was quite busy.

The biggest chunk is procfs. Removing a /proc entry waits until every
call into the entry has returned and that includes the copy to and from
userspace. So readers and writers could hold up remove_proc_entry() for
as long as they wanted by faulting on their buffer, often while the
caller held RTNL or some other lock.

procfs now owns the data path the same way kernfs does and the code of
an entry never accesses userspace memory while the entry is pinned. That
meant converting nearly every procfs entry in the tree and on the way we
found a lot of old bugs in /proc handlers. The procfs fixes from the
-rc4 pull request that you wanted to leave for the merge window are in
there as well.

The lookup pull request contains the work to refuse files on pseudo
filesystems as backing files. loop took any regular file that
implements ->read_iter() as a backing file, including files in procfs
and sysfs. And since the loop worker runs with kernel credentials
anyone with access to a loop device could get around the capable()
checks in a lot of sysfs ->store() methods.

All pseudo filesystems now raise SB_I_PSEUDO and loop, zloop, the nvme
and scsi targets, fuse passthrough, the usb mass storage gadget, erofs
and acct(2) refuse files on them. overlayfs doesn't accept pseudo
filesystems as upper layers anymore either.

Filesystems don't set SB_RDONLY after errors anymore. Doing that from
whatever context ran into the error and without holding s_umount broke
freezing. Instead, there's a generic emergency read-only state that the
VFS enforces. On top of that there's work from Josef so a single stuck
mount or unmount can't take sync(2), drop_caches and friends down with
it anymore, and we take freeze protection in a bunch of places that
didn't.

Your readdir series to copy directory entries out after the directory
lock has been dropped is in here together with the follow-up work we
discussed. Listing big directories is 8-21% faster now.

There's a new simple api that allows to create a directory and opens it
in one go so userspace doesn't have to race between mkdir() and open()
anymore.

Unmounting doesn't wait for an expedited RCU grace period anymore when
nothing else holds the mounts. On a 64 CPU VM that grace period was half
of the time a mount and umount pair takes. And a lookup can't get to
what a mount covered anymore when the name it was mounted on is removed
in another mount namespace.

pidfds gain PIDFD_GET_EXE, PIDFD_GET_CWD and PIDFD_GET_ROOT ioctls, and
pidfd_getfd(), process_madvise() and process_mrelease() now require the
target to be visible in the caller's pid namespace. A task that dropped
CAP_SETFCAP can't get around the CAP_SETFCAP rule for mapping uid 0 in a
user namespace through setns() or ptrace anymore.

netfs replaces folio_queue with bvecq, a chain of bio_vec arrays that
network filesystems can use to assemble whole messages. It also
contains a set of cifs fixes for cache=strict which lost data since the
switch to netfslib.

kernfs gets rid of the stalls that cgroup mkdir and rmdir ran into
under load. And in the cred pull request Josef moved all the "same
user" checks between two tasks into one place.

The oom killer doesn't kill a process through its vfork() child anymore
and Landlock's TSYNC doesn't take exec_update_lock anymore either.

Smaller items include the removal of omfs, O_TMPFILE for FAT, direct
I/O reads in iomap that are up to 12% faster, a fix for stalls in
writeback of dying cgroups, a fix so kdump doesn't panic on a machine
check while copying the memory of the crashed kernel, a memory ordering
fix for the lockless file lookup, and the usual pile of misc changes and
fixes.

Thanks!
Christian
