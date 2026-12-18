Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614451;
	b=xelN3oSvN6LNw0kFbY0LVBIFq3jdygjSTYfEE8NYZibQ9ZcNzUqSxhuNVQ2/ZLpWrTde
	 HTqSYbvkxFlKVCx7nc2c0VPO3dhpwz30rFvr6dhNoHrJCmfg2e2nbNaVCcC/Dzc9SSEFQ
	 W/S8pD8lRWY0wrw3OZCIMbVGsvNOacutQrCLdfs+U1cpcdPGu7NhObdejGAD5bwcNxabu
	 UeZzS6Gp+ZPJ2j/2hlmzcJYb0ufVTuv+vM5shOGjYjXZhiH3VN+aWdx1zurPKy6WkzsmL
	 XTYdWMerraCTfWxwIm+9KVZxABZBJSCYgs7p5kco1GDJJuj2ca/BL4x10FCbb78L5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=BGL9tL29Fc8Hu/seuXIm4D/5mF329liNCg4NcObQmM0=;
	b=GJq3GNusXD8OM1yyQoHv5fbt868s/gJfhnYGkZS2NUCq8BBLCxCcQFVHz972WyqLE1W/
	 aqd+nvWPxuH3FYDBIi++aNeysRyleJj7jK2mi2o4JHUP2r+12A6qbmHwiiakCBuCrcp2l
	 lgyRj02N7aORhI9T0VgyriAu4Be2guM2/EJJB8jTFcP/sgdmP+KsNn+KehoBaUhC2dgMM
	 CaYTG+9oNmucci6bz7d/vR//5KJtWkgq3+k/Yeir2INGrA1/PaPt84QWcsc93SLGas4Mm
	 y3+ocSHxDNQE7lOxdqdC/JSXXbcQDkvQ1gUUaDVRd5WSC/ARG9M8T+mxmdq61FNztYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4CwvFY3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F02606A689;
	Fri, 18 Dec 2026 17:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4CwvFY3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D14D11F000DB;
	Fri, 18 Dec 2026 17:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614451;
	bh=BGL9tL29Fc8Hu/seuXIm4D/5mF329liNCg4NcObQmM0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z4CwvFY3mvW0dX/kNMhXatSX6/O2WJIndhtI8jNLJO1C2Ue9qeyHPfUWcLrAptlnv
	 Lrlw/4wTKW8tQ4QVVROCA7Pkx0EzurBvMqmeASlzNi7sTThxLbUKdHLaiRmPNJlog3
	 xVnJLBwdLgNDROSNnoqygMbbDIan9m61xpasfwIIaCx70hexZ4ftynXJ/pV3J4TUD1
	 ikDhNUYtHhBgpiOXhcTdIWJQfQvTL6FhAvDGG46boLY7WyOfM6biDblTAW/Qud8RBm
	 r2GxBpYYXewSWPdSMcRQ/68cO+WDbhnN/MFmyw5vosAv0KEsPvSQvZtX2UXnNlSxGL
	 3HKtodC0HyUkQ==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 17/21 for v7.5] vfs procfs
Date: Fri, 18 Dec 2026 18:19:01 +0100
Message-ID: <20261218-vfs-7.5-rc1.procfs-86a9f6af6565@brauner>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=41074; i=brauner@kernel.org; h=from:subject:message-id; bh=w1ShQfPjSranMBLMYr8gmga67v2Ypo8ZpH4HScAsE28=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWsnx68mkWx96sRQ9AF8PO/2go1bkFO0WoBzU kIG89flEC6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrJwAKCRCOsFbVPuyx LTQ8EADYrFhili9E1FSPNRbVzCqqSDNDhCpIUXxeA4TK5gnuah1W6ka3OuIbPzPxdws37l7EbiO Rl0vkRRl4hcxnXDz9cwdOKqFxyR8aZI1rggdiuNpm1sZtzw6tydOsL2Ici1EjzYc+/zn7KPR5UD rWS5Ax8HXIdzmx5MR+nXyImbsFhfx7tVEm+SHZ1zgkbD+e8DE3qlxZnVs/mGNhNBNJZXQm3vCFo pMjx5DoVG/uyUymu8nH9zzLZxrt2H8lK46QwbwflqEc2SP7MO0/My+89wmFkgXpawA+jjeiYuds ipk5fUEX61WvZhAKcCk2kWGs/Ak8/s/2qrfb79dj4gizlyFy0QksqFIZVz1Tkw+W6Rm83OjAaRh jyNb1G6cY8J41BKfwHO58sOcbD7XsXkTN8/DV7Yo7WPHwSxjK7dM2ky8xExvcZqYeAdGmBpw34d NtK1tD6HYTZULjHuKC/cxGwH/1iV3H1WIa4NNbJcD11ePgIbJtxsAzz53RhzqekUkmnogHCQBU4 dUwH7kGkrOU0JgZNwXIob6ykSbyazA/pTFoWia+XXVxZ5w9y8TviNvcyK1sMXFzMgtBYyZRZ3c4 6hTRq9sKnRFO/u316uUgU1ExpfoQZ41MyE3Tf2mQj013IkKbooZOPn3n5oDRYFUS8Qo+UxCjTyB r/uE0fLCG
 pdaRbg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the procfs work for this cycle. Most of it moves procfs to
what kernfs does so that removing a /proc entry doesn't wait for readers
or writers that fault on their buffer anymore.

It also contains the procfs fixes from the -rc4 fixes pull request that
you wanted to leave for the merge window. They're unchanged and
everything else in here is based on them.

- Move procfs to what kernfs does

  remove_proc_entry() waits until every call into the entry has
  returned. For a seq_file entry that includes the copy to userspace in
  seq_read_iter(). And ->proc_read(), ->proc_write() and ->proc_ioctl()
  copy to and from userspace themselves.

  Readers and writers can make a page fault in that copy take as long as
  they want, e.g., with userfaultfd or by punching holes into a memfd
  over and over. And callers of remove_proc_entry() like to hold locks
  while they wait. For example, addrconf holds RTNL when it removes
  /proc/net/dev_snmp6/<dev> and xt_hashlimit holds hashlimit_mutex which
  is shared by all network namespaces.

  If we want to fix this for all entries we need a big hammer. That
  means reworking how procfs handles data. So procfs now owns the data
  path the way kernfs does. The code of an entry only runs with the
  entry pinned and doesn't touch userspace memory:

  * procfs owns the seq_file. An entry declares its seq_operations, or
    just a show function, and the size of its private state in struct
    proc_ops. procfs opens and frees the seq_file and reads and seeks
    through it directly. The entry is pinned from ->start() to ->stop()
    and the copy to userspace happens after that. proc_create_seq() and
    friends, which is most of /proc/net, are switched over in one go and
    the simple single_open() and seq_open() users are converted with a
    coccinelle script.

  * procfs copies in what is written before it pins the entry and hands
    the entry a NUL-terminated kernel copy through ->proc_write_buf().
    The copy is limited to a page unless the entry requests more.
    Entries that take binary data in pieces, like the PCI config space,
    can request that a larger write comes up short instead.

  * Reads that don't go through seq_file fill a kernel buffer in
    ->proc_read_buf() and procfs copies that to userspace after dropping
    the pin. Like for kernfs the buffer is a page unless the entry
    requests more and a larger read comes up short. /proc/vmcore,
    /proc/config.gz and ALSA's data entries, whose readers want all of a
    large file in one read, request that procfs fills their reads in
    pieces.

  * The command number doesn't reliably tell what an ioctl copies, e.g.,
    the PCI ioctls aren't encoded at all. Instead, an entry lists its
    commands in ->proc_ioctl_args together with what goes in and what
    comes back out, similar to DRM's ioctl tables. procfs copies the
    argument in before it pins the entry and back out afterwards. 32-bit
    tasks go through the same table and the compat hooks are gone.

  * procfs wraps the vm_operations of an entry's mappings the way kernfs
    does it for sysfs files. ->fault(), ->page_mkwrite(), ->access() and
    ->open() then run with the entry pinned as well. When the entry is
    removed the mappings in its own address space are unmapped and a
    fault into one of them gets SIGBUS. Before that the fault handler of
    /proc/vmcore could run after vmcore_cleanup() had freed what it
    looks at.

  * An entry with a ->proc_poll() queued waiters on a wait queue of its
    own and procfs only pinned the entry around the call. But the
    waiters stay on that queue, also after the entry was removed and its
    owner freed the queue. For sunrpc that was a use-after-free and md
    had to wake up its waiters in a loop until nobody was left when the
    module was unloaded. Now procfs owns the wait queue, the owner calls
    proc_poll_notify() to wake up waiters, and ->proc_poll() doesn't get
    a poll_table anymore.

  * The pin is a read lock to lockdep and removing an entry takes the
    write side while it waits for the last user, the same way kernfs
    does it for its active reference. A method that takes a lock that is
    also held while the entry is removed is now reported by lockdep
    instead of having to be found by reading the code. The rtc bug fixed
    in here was found that way.

  On top of that the entries are converted in four series, one patch per
  subsystem and method: the arch and platform entries, the driver
  entries, the fs, kernel and mm entries and the net entries. Afterwards
  ->proc_read(), ->proc_read_iter(), ->proc_write(), ->proc_ioctl() and
  ->proc_compat_ioctl() are removed and nothing in struct proc_ops takes
  a __user pointer anymore. One set of file_operations serves every
  entry like kernfs_file_fops does.

  The few entries that are never removed and keep copying to userspace
  directly, kcore, kmsg, the kpage files, /proc/profile and
  /proc/kallsyms, get their own file_operations. procfs never pins them
  so nothing can wait for them anyway.

- Fix old bugs in procfs and /proc handlers

  Moving procfs over touches nearly every ->proc_read(), ->proc_write()
  and ->proc_ioctl() in the tree. Going through all of them we found a
  lot of old bugs that have nothing to do with the rework. Most of them
  are marked for stable:

  * readdir of /proc and /proc/sys resumed a listing at a counted
    position. An entry that was added or removed between two
    getdents64() calls made the next call repeat or skip an entry. Both
    now resume after the last name they returned like kernfs does.

  * read(), write() and getdents64() on /proc/sys copied to and from
    userspace with the sysctl table held. A copy that faults for as long
    as userspace wants kept unregister_sysctl_table() waiting and
    addrconf calls that under RTNL. readlink() of a /proc symlink did
    the same to remove_proc_entry().

  * On NOMMU mapping a /proc file privately reads it with
    nommu_region_sem held and reading /proc/maps takes that lock as
    well. That let any user hang the machine. Mapping procfs files on
    NOMMU fails now.

  * pktgen lets userspace pick the name of the /proc file of a device.
    Once pktgen is loaded an unprivileged user could use that from
    namespaces of its own to get an entry registered below a regular
    file and freed behind pktgen's back.

  * The sunrpc channel files queued their waiters on a wait queue that
    is freed with the network namespace. An unprivileged user could poll
    the channel file of a namespace of its own and let the namespace die
    to trigger a use-after-free.

  * esas2r took the lengths of its ioctls from userspace without
    checking them through a file that everyone can open. And PCI and
    isapnp truncated the file position to an int so a pread() or
    pwrite() at a huge offset accessed config space far outside of the
    file.

  * proc_remove() removed by name so removing an entry that was already
    gone could take out a different one.

  * The /proc handlers of ALSA, powerpc, xtensa, scsi, PNP, rtc, s390,
    sparc, um, zorro, toshiba_acpi, libipw, lockd, ntfs3, psi and
    profiling are fixed as well. Several of them read outside of their
    buffer, handed out uninitialized or freed memory or only took part
    of a write.

- Stop /proc/<pid> files at a privileged exec

  Some files in /proc/<pid> check access when they're opened but look at
  the task on every read: fdinfo/<fd>, ksm_stat, ksm_merging_pages and
  the fd/ and fdinfo/ directories. They keep working after the task
  executed a setuid binary and tell the opener which file descriptors
  the setuid binary has open, their fdinfo and its ksm counters. It's a
  weak information leak but there's no reason to allow it either.

  The files now remember the task's ->self_exec_id when they're opened.
  Once the task executed another program the file only keeps working if
  its opener would be allowed to open it now. Only the opener counts,
  not the reader. Otherwise you could just hand the file to a setuid
  binary as stdin and let it do the reading for you. The check needs
  exec_update_lock but the task's own threads don't take it so
  /proc/self is unaffected.

  There's also a fix for lookups in fd/ that start at a file descriptor
  for the directory and went by an outdated owner of the directory. The
  owner is now updated on every permission check of fd/ unless the
  caller is the task itself. That's technically correct but I worry a
  little about performance regressions. We can certainly try though.

- Add KALLSYMS_QUERY_BY_NAME and KALLSYMS_QUERY_BY_ADDR ioctls to
  /proc/kallsyms

  Resolving even a few symbols or addresses currently requires reading
  and parsing all of /proc/kallsyms which is often several megabytes and
  takes thousands of read() calls.

  KALLSYMS_QUERY_BY_NAME finds a symbol by name, or by prefix with
  KALLSYMS_QUERY_NAME_PREFIX, in vmlinux and then in the modules or in a
  single module. Each call returns one match and its position so the
  next call can continue from there. KALLSYMS_QUERY_BY_ADDR finds the
  symbol for an address. Both return the address, the size and
  optionally the name and the module of the symbol. They fail with
  -EPERM if the opener can't see kernel addresses in the file.

  With this libbpf can resolve 11 typeless ksyms in 4.41 ms instead of
  152.6 ms and Perfetto's symbolizer initializes in 0.04 ms instead of
  131 ms.

- Add a kcore= boot parameter so /proc/kcore can be disabled. Anything
  with CAP_SYS_RAWIO can read all of kernel memory through /proc/kcore
  but CAP_SYS_RAWIO may only be needed for hardware access. Currently,
  the only ways to turn it off on a kernel built with
  CONFIG_PROC_KCORE=y are lockdown=confidentiality or an LSM.

- Fail a /proc/<pid> lookup if the pid of the new inode doesn't match
  the name. An exec in the looked up thread could swap the pids in
  between and the dentry then stays valid even after another process got
  that pid. That could be used to trick a new program into using the
  wrong /proc/self.

- Drop exec_update_lock before proc_ns_readlink() copies the name of the
  namespace to userspace. A copy that faults on a FUSE mapping or a
  userfaultfd range held the lock for as long as the caller wanted. An
  exec of the task then waited for it past the point of no return and
  everything else that needs the lock, e.g., a read of /proc/<pid>/stat,
  waited behind the exec.

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

This conflicts with three of the earlier tags in this pull request
series, so please merge it after them:

- with vfs-7.5-rc1.mount
- with vfs-7.5-rc1.directory and vfs-7.5-rc1.lookup

Both resolve by keeping both sides:

diff --cc tools/testing/selftests/proc/.gitignore
--- a/tools/testing/selftests/proc/.gitignore
+++ b/tools/testing/selftests/proc/.gitignore
@@@ -20,7 -22,12 +22,13 @@@
  /proc-uptime-001
  /proc-uptime-002
  /proc-pidns
 +/proc-unmountable
+ /proc-remove-slow-config-reader
+ /proc-remove-slow-sysctl
+ /proc-remove-slow-reader
+ /proc-remove-mapped
+ /proc-remove-slow-readlink
+ /proc-remove-slow-writer
  /read
  /self
  /setns-dcache
diff --cc tools/testing/selftests/proc/Makefile
--- a/tools/testing/selftests/proc/Makefile
+++ b/tools/testing/selftests/proc/Makefile
@@@ -29,7 -30,15 +30,16 @@@ TEST_GEN_PROGS += setns-sysvip
  TEST_GEN_PROGS += thread-self
  TEST_GEN_PROGS += proc-multiple-procfs
  TEST_GEN_PROGS += proc-fsconfig-hidepid
+ TEST_GEN_PROGS += proc-remove-polled
+ TEST_GEN_PROGS += proc-sysctl-readdir-churn
  TEST_GEN_PROGS += proc-pidns
 +TEST_GEN_PROGS += proc-unmountable
+ TEST_GEN_PROGS += proc-remove-slow-sysctl
+ TEST_GEN_PROGS += proc-remove-slow-config-reader
+ TEST_GEN_PROGS += proc-remove-slow-reader
+ TEST_GEN_PROGS += proc-remove-mapped
+ TEST_GEN_PROGS += proc-remove-slow-readlink
+ TEST_GEN_PROGS += proc-pid-setuid-exec
+ TEST_GEN_PROGS += proc-remove-slow-writer

  include ../lib.mk

Merge conflicts with other trees
================================

[1]: https://lore.kernel.org/linux-next/axbH7iJwCtf2eaeX@sirena.org.uk

This conflicts with the net-next tree.

[2]: https://lore.kernel.org/linux-next/avzid_ZRuSyAKfRd@sirena.org.uk

This conflicts with the scsi-mkp tree:

diff --cc drivers/scsi/scsi_devinfo.c
--- a/drivers/scsi/scsi_devinfo.c
+++ b/drivers/scsi/scsi_devinfo.c
@@@ -678,14 -683,37 +678,19 @@@ static const struct seq_operations scsi
   * To use, echo "vendor:model:flag" > /proc/scsi/device_info
   */
  static ssize_t proc_scsi_devinfo_write(struct file *file,
 -				       const char __user *buf,
 +				       char *buffer,
  				       size_t length, loff_t *ppos)
  {
 -	char *buffer;
 -	ssize_t err = length;
+ 	int ret;
+
 -	if (!buf || length>PAGE_SIZE)
 +	if (length == PAGE_SIZE && buffer[PAGE_SIZE-1])
  		return -EINVAL;
 -	buffer = kmalloc(PAGE_SIZE, GFP_KERNEL);
 -	if (!buffer)
 -		return -ENOMEM;
 -	if (copy_from_user(buffer, buf, length)) {
 -		err =-EFAULT;
 -		goto out;
 -	}
 -
 -	if (length < PAGE_SIZE)
 -		buffer[length] = '\0';
 -	else if (buffer[PAGE_SIZE-1]) {
 -		err = -EINVAL;
 -		goto out;
 -	}

- 	scsi_dev_info_list_add_str(buffer);
+ 	ret = scsi_dev_info_list_add_str(buffer);
+ 	if (ret)
+ 		return ret;
+
 -out:
 -	kfree(buffer);
 -	return err;
 +	return length;
  }

  static const struct proc_ops scsi_devinfo_proc_ops = {

[3]: https://lore.kernel.org/linux-next/avzikEWdwmyD11rJ@sirena.org.uk

This conflicts with the pagemap-headers tree. Drop <linux/pagemap.h> and keep
the <linux/uio.h> include this tree adds:

diff --cc net/sunrpc/cache.c
--- a/net/sunrpc/cache.c
+++ b/net/sunrpc/cache.c
@@@ -27,8 -27,6 +27,7 @@@
  #include <linux/net.h>
  #include <linux/workqueue.h>
  #include <linux/mutex.h>
- #include <linux/pagemap.h>
 +#include <linux/uio.h>
  #include <asm/ioctls.h>
  #include <linux/sunrpc/types.h>
  #include <linux/sunrpc/cache.h>

[4]: https://lore.kernel.org/linux-next/axa6PEdeL1kMoX9p@sirena.org.uk

This conflicts with the powerpc tree:

diff --cc arch/powerpc/kernel/rtas_flash.c
--- a/arch/powerpc/kernel/rtas_flash.c
+++ b/arch/powerpc/kernel/rtas_flash.c
@@@ -299,8 -298,8 +299,8 @@@ static ssize_t rtas_flash_read_num(stru
  	mutex_unlock(&rtas_update_flash_mutex);

  	/* Read as number */
 -	sprintf(msg, "%d\n", status);
 -	return memory_read_from_buffer(buf, count, ppos, msg, strlen(msg));
 +	len = scnprintf(msg, sizeof(msg), "%d\n", status);
- 	return simple_read_from_buffer(buf, count, ppos, msg, len);
++	return memory_read_from_buffer(buf, count, ppos, msg, len);
  }

  /* We could be much more efficient here.  But to keep this function

[5]: https://lore.kernel.org/linux-next/ayAFbiq0ReugLA_F@sirena.org.uk
     https://lore.kernel.org/linux-next/20261215125519.2417921-1-sashal@kernel.org
     https://lore.kernel.org/linux-next/20261213184407.1714862-1-sashal@kernel.org

This conflicts with the mm tree. Keep the two new includes and drop
<linux/compat.h>:

diff --cc mm/alloc_tag.c
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@@ -6,9 -6,6 +6,8 @@@
  #include <linux/kallsyms.h>
  #include <linux/module.h>
  #include <linux/mutex.h>
 +#include <linux/panic.h>
 +#include <linux/preempt.h>
- #include <linux/compat.h>
  #include <linux/page_ext.h>
  #include <linux/pgalloc_tag.h>
  #include <linux/proc_fs.h>

The other part merges cleanly but doesn't work. Commit 02b683caebd4
("alloc_tag: introduce IOCTLs to toggle allocation tracepoints") from
the mm tree adds ALLOCINFO_IOC_TOGGLE_TRACE as a plain ioctl that copies
its argument from userspace itself. With this tree procfs only passes
the commands listed in allocinfo_ioctl_args to ->proc_ioctl_buf() and
hands it a kernel copy of the argument. So ALLOCINFO_IOC_TOGGLE_TRACE
fails with ENOTTY and the alloc_tag selftests fail. The merge needs this
on top:

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -483,7 +483,7 @@ static void alloc_tag_trace_toggle(struct alloc_tag *tag, bool enable)
  * ALLOCINFO_IOC_GET_AT. Tags already in the requested state are not an error.
  * Requires CAP_SYS_ADMIN.
  */
-static int allocinfo_ioctl_toggle_trace(struct seq_file *m, void __user *arg)
+static int allocinfo_ioctl_toggle_trace(struct seq_file *m, void *arg)
 {
 	struct allocinfo_toggle_traces params;
 	struct codetag_iterator iter;
@@ -496,8 +496,7 @@ static int allocinfo_ioctl_toggle_trace(struct seq_file *m, void __user *arg)
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;

-	if (copy_from_user(&params, arg, sizeof(params)))
-		return -EFAULT;
+	memcpy(&params, arg, sizeof(params));

 	if (!allocinfo_filter_valid(&params.filter))
 		return -EINVAL;
@@ -559,6 +558,7 @@ static const struct proc_ioctl_arg allocinfo_ioctl_args[] = {
 	PROC_IOCTL_IOC(ALLOCINFO_IOC_CONTENT_ID),
 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_AT),
 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_NEXT),
+	PROC_IOCTL_IOC(ALLOCINFO_IOC_TOGGLE_TRACE),
 };

 static const struct proc_ops allocinfo_proc_ops = {

The following changes since commit 7e1392a42ea288d70a266f6553fe06f57f8647ea:

  Merge tag 'net-7.4-rc3' of git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net (2026-11-12 12:26:14 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.procfs

for you to fetch changes up to 4f0f04da3140e0a8791bc38cb96442a879770f35:

  Merge patch series "kallsyms: Add KALLSYMS_QUERY_BY_NAME and KALLSYMS_QUERY_BY_ADDR ioctls" (2026-12-18 11:14:10 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.procfs

Please consider pulling these changes from the signed vfs-7.5-rc1.procfs tag.

Thanks!
Christian

----------------------------------------------------------------
Chris Down (1):
      proc/kcore: allow disabling /proc/kcore at boot

Chris Mason (1):
      proc: reject a pid inode that doesn't match its name

Christian Brauner (187):
      scsi: esas2r: don't copy kernel pointers out in EXPRESS_IOCTL_GET_MOD_INFO
      ALSA: cs46xx: hand the region to the region proc files
      PNP: isapnp: don't go on when isapnp_cfg_begin() fails
      xtensa: simdisk: remove the proc entry before the disk
      powerpc/pseries: put the node that the ofdt property commands look up
      lockd: don't hand out the terminator of nlm_end_grace
      powerpc/pseries/lparcfg: don't drop the last byte of a write
      profiling: report it when /proc/profile can't be created
      zorro: size the proc files like what they serve
      sparc: led: consume the whole write
      powerpc/rtas: consume the whole write to /proc/powerpc/rtas/progress
      sched/psi: don't drop the last byte of a trigger write
      ALSA: info: keep what was written when a text entry's buffer grows
      rtc: don't remove /proc/driver/rtc with ops_lock held
      proc: sysctl: don't stop readdir at an entry that is being unregistered
      PCI/proc: don't truncate the position of config space accesses
      PNP: isapnp: don't read past the end of the buffer on a large pread()
      s390/dasd: don't look in front of the buffer on an empty write
      platform/x86: toshiba_acpi: reject malformed brightness and fan writes
      xtensa: simdisk: don't read the file name without the lock
      powerpc/rtas_flash: don't read past the validate message
      powerpc/rtasd: zero the error log buffer
      ALSA: info: don't write past the end of a data entry
      scsi: BusLogic: don't return 0 from writes to the proc file
      scsi: ips: don't return 0 from writes to the proc file
      wifi: libipw: don't return 0 from writes to debug_level
      scsi: core: NUL-terminate what is written to the host proc files
      um: NUL-terminate what is written to /proc/exitcode
      ntfs3: don't warn when a huge label is written
      proc: don't walk through a non-directory when resolving a name
      net: pktgen: reject device names with a '/'
      net: pktgen: don't register a device file under a name that is taken
      net: pktgen: let go of a renamed device when it is unregistered
      proc: resume readdir after the last name it returned
      selftests/proc: check a /proc listing while entries come and go
      proc: let proc_remove() remove the entry it was given
      proc: warn about entries left in /proc/net of a dying namespace
      proc: don't let NOMMU map procfs files
      proc/vmcore: don't let vmcore_cleanup() run twice at once
      sunrpc: make queue_wait a global wait queue again
      scsi: esas2r: bound the lengths of the HBA, SMP and firmware ioctls
      powerpc/pseries: bound the lengths in the ofdt property parser
      powerpc/pseries/lparcfg: return h_get_ppp()'s status as a long
      proc: sysctl: resume readdir after the last name it returned
      selftests/proc: check a sysctl listing while entries come and go
      proc: sysctl: copy to and from userspace without holding the table
      proc: sysctl: look at the table under sysctl_lock when creating an inode
      proc: sysctl: don't hold the tables while readdir copies to userspace
      selftests/proc: check that faulting sysctl accesses don't hold up removal
      proc: don't pin a symlink's entry while readlink() copies it out
      selftests/proc: check that a faulting readlink() doesn't hold up removal
      Merge patch series "proc: fix a few old bugs in /proc handlers (Part 1/7)"
      proc: get the inode from the file instead of ->private
      proc: add helpers for files that outlive an execve()
      proc: stop fdinfo files at a privileged execve()
      proc: stop the ksm files at a privileged execve()
      proc: stop fd directories at a privileged execve()
      proc: refresh the owner of fd/ before checking access
      selftests/proc: check /proc/<pid> files across a set-user-ID exec
      Merge patch series "proc: stop /proc/<pid> files at a privileged execve()"
      proc: drop the compat file operations
      proc: add pde_pin() and pde_unpin()
      proc: share the readdir cursor with sysctl
      proc: wait for the last user of an entry with wait_var_event()
      proc: keep the open files of an entry in an open node
      proc: make room for more entry flags
      proc: let procfs own the seq_file of seq_file entries
      proc: let procfs own the seq_file of proc_create_seq() and friends
      proc: let procfs own the seq_file of DEFINE_PROC_SHOW_ATTRIBUTE() files
      treewide: let procfs own the seq_file of simple proc entries
      selftests/proc: check that a faulting reader doesn't hold up removal
      seq_file: add seq_preallocate()
      proc: let procfs own the seq_file of /proc/stat
      proc: let procfs copy in writes before pinning the entry
      proc: copy in writes to the network namespace entries before pinning
      proc: let procfs copy out reads that don't go through seq_file
      fs/proc/vmcore: let procfs copy out reads
      proc: let procfs copy ioctl arguments in and out
      proc: pin the entry around the vm_operations of its mappings
      selftests/proc: check that a mapped entry can be removed
      proc: let lockdep check the pin
      proc: own the wait queue of an entry with a ->proc_poll()
      Documentation: seq_file: describe how a /proc file uses seq_file
      Merge patch series "proc: let procfs own the data path (Part 2/7)"
      alpha: srm_env: let procfs copy in writes
      ARM: alignment: let procfs copy in writes
      ARM: atags: let procfs copy out reads of /proc/atags
      m68k/bootinfo: let procfs copy out reads of /proc/bootinfo
      powerpc/rtas: let procfs copy in writes
      powerpc/rtas: let procfs copy out reads
      powerpc/rtasd: let procfs own the wait queue of the rtas error log
      powerpc/pseries: let procfs copy in writes
      powerpc/procfs: let procfs copy out reads of /proc/powerpc/systemcfg
      sh: alignment: let procfs copy in writes
      sparc: led: let procfs copy in writes
      um: let procfs copy in writes
      x86/mtrr: let procfs own the seq_file of /proc/mtrr
      x86/mtrr: let procfs copy in writes to /proc/mtrr
      x86/mtrr: let procfs copy the ioctl arguments of /proc/mtrr
      xtensa: simdisk: let procfs copy in writes
      xtensa: simdisk: let procfs copy out reads
      ACPI: proc: let procfs copy in writes to /proc/acpi/wakeup
      macintosh/via-pmu: let procfs copy in writes to the options file
      platform/x86: thinkpad_acpi: let procfs copy in writes
      platform/x86: toshiba_acpi: let procfs copy in writes
      PNP: pnpbios: let procfs copy in writes
      PNP: isapnp: let procfs copy out reads
      Merge patch series "proc: convert the arch and platform entries (Part 3/7)"
      nubus: let procfs own the seq_file of the resource files
      zorro: let procfs copy out reads
      PCI/proc: let procfs copy in config space writes
      PCI/proc: let procfs copy out config space reads
      PCI/proc: let procfs handle the ioctls
      md: let procfs own the seq_file of /proc/mdstat
      md: let procfs own the wait queue of /proc/mdstat
      s390/dasd: let procfs copy in writes to /proc/dasd/statistics
      s390/cio: let procfs copy in writes
      scsi: let procfs own the seq_file of the host files
      scsi: core: let procfs copy in writes
      selftests/proc: check that a faulting writer doesn't hold up removal
      scsi: sg: let procfs own the seq_file of allow_dio and def_reserved_size
      scsi: sg: let procfs copy in writes
      scsi: esas2r: let procfs copy the ioctl argument of the ATTONode file
      hwmon: (dell-smm) let procfs copy the i8k ioctl arguments
      fbdev: viafb: let procfs copy in writes
      usb: gadget: function: rndis: let procfs copy in writes
      wifi: ipw2x00: let procfs copy in writes to the debug level
      tty: sysrq: let procfs copy in writes to /proc/sysrq-trigger
      Input: let procfs own the wait queue of /proc/bus/input/devices
      ALSA: info: let procfs own the seq_file of text entries
      ALSA: info: let procfs copy in writes
      ALSA: info: let procfs copy out reads of data entries
      ALSA: info: drop the ioctl hook of data entries
      ALSA: info: drop the poll_table from the info entry poll op
      Merge patch series "proc: convert the driver entries (Part 4/7)"
      jbd2: let procfs own the seq_file of the info file
      jfs: let procfs copy in writes to the loglevel file
      lockd: let procfs copy in writes to nlm_end_grace
      lockd: let procfs copy out reads of nlm_end_grace
      nfsd: factor out setting up the exports seq_file
      nfsd: let procfs own the seq_file of /proc/fs/nfs/exports
      ntfs3: let procfs copy in writes to the label file
      smb: client: let procfs own the seq_file of the smbdirect files
      smb: client: let procfs copy in writes
      genirq/proc: let procfs copy in the affinity masks
      latencytop: let procfs copy in writes to /proc/latency_stats
      locking/lockdep: let procfs own the seq_file of /proc/lock_stat
      locking/lockdep: let procfs copy in writes to /proc/lock_stat
      sched/psi: let procfs own the seq_file of the pressure files
      sched/psi: let procfs copy in trigger writes
      sched/psi: mark the pressure files permanent
      sched/psi: let procfs own the wait queue of the pressure files
      module: procfs: let procfs own the seq_file of /proc/modules
      dyndbg: let procfs copy in writes to /proc/dynamic_debug/control
      ipc: let procfs own the seq_file of the sysvipc files
      alloc_tag: let procfs own the seq_file of /proc/allocinfo
      alloc_tag: let procfs copy the ioctl arguments of /proc/allocinfo
      mm/swapfile: let procfs own the seq_file of /proc/swaps
      mm/swapfile: let procfs own the wait queue of /proc/swaps
      kernel/configs: let procfs copy out reads of /proc/config.gz
      selftests/proc: check that unloading configs doesn't wait for a reader
      Merge patch series "proc: convert the fs, kernel and mm entries (Part 5/7)"
      atm: let procfs copy out reads of the device files
      l2tp: let procfs own the seq_file of /proc/net/pppol2tp
      net: pktgen: let procfs copy in commands
      netfilter: xt_recent: let procfs own the seq_file
      netfilter: xt_recent: let procfs copy in writes
      SUNRPC: let procfs own the seq_file of the cache content file
      SUNRPC: let procfs copy in writes
      SUNRPC: let procfs copy out reads
      SUNRPC: drop the ioctl of the procfs channel files
      SUNRPC: let procfs own the wait queue of the procfs channel files
      samples/kfifo: let procfs copy in writes
      samples/kfifo: let procfs copy out reads
      selftests/proc: check that removing a polled entry wakes its pollers
      Merge patch series "proc: convert the net entries and the kfifo samples (Part 6/7)"
      proc: give kcore, kmsg, the kpage files and profile their own file_operations
      kallsyms: give /proc/kallsyms its own file_operations
      proc: drop ->proc_write()
      proc: drop ->proc_ioctl() and ->proc_compat_ioctl()
      proc: drop ->proc_read() and ->proc_read_iter()
      proc: drop the poll_table from ->proc_poll()
      proc: set the permanent flag before an entry is published
      Merge patch series "proc: drop the __user methods (Part 7/7)"
      Merge patch series "/proc/self tricks"
      proc: copy namespace link after dropping exec_update_lock
      Merge patch series "kallsyms: Add KALLSYMS_QUERY_BY_NAME and KALLSYMS_QUERY_BY_ADDR ioctls"

Samuel Wu (8):
      Documentation: ioctl-number: Add PROCFS_IOCTL_MAGIC range 0x10-0x11
      module: Add module_kallsyms_query_name()
      bpf: Add bpf_kallsyms_query_name()
      kallsyms: Add KALLSYMS_QUERY_BY_NAME ioctl to /proc/kallsyms
      kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl to /proc/kallsyms
      docs/procfs: Document KALLSYMS_QUERY_* ioctls on /proc/kallsyms
      tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h
      selftests/proc: Add KALLSYMS_QUERY_* ioctl tests

Sasha Levin (1):
      selftests/proc: avoid an ordered comparison of function pointers

 Documentation/admin-guide/kernel-parameters.txt    |   6 +
 Documentation/filesystems/porting.rst              |  68 ++
 Documentation/filesystems/proc.rst                 |   9 +
 Documentation/filesystems/seq_file.rst             |  42 +-
 .../sound/kernel-api/writing-an-alsa-driver.rst    |  10 +-
 Documentation/userspace-api/ioctl/ioctl-number.rst |   2 +
 arch/alpha/kernel/srm_env.c                        |  22 +-
 arch/arm/kernel/atags_proc.c                       |   6 +-
 arch/arm/mm/alignment.c                            |  17 +-
 arch/m68k/kernel/bootinfo_proc.c                   |   6 +-
 arch/powerpc/kernel/proc_powerpc.c                 |   6 +-
 arch/powerpc/kernel/rtas-proc.c                    |  93 +--
 arch/powerpc/kernel/rtas_flash.c                   |  64 +-
 arch/powerpc/kernel/rtasd.c                        |  34 +-
 arch/powerpc/platforms/pseries/lpar.c              |  34 +-
 arch/powerpc/platforms/pseries/lparcfg.c           |  24 +-
 arch/powerpc/platforms/pseries/reconfig.c          |  46 +-
 arch/sh/mm/alignment.c                             |  17 +-
 arch/sparc/kernel/led.c                            |  25 +-
 arch/um/drivers/mconsole_kern.c                    |  11 +-
 arch/um/kernel/exitcode.c                          |  23 +-
 arch/x86/kernel/cpu/mtrr/if.c                      |  95 +--
 arch/xtensa/platforms/iss/simdisk.c                |  56 +-
 drivers/acpi/proc.c                                |  19 +-
 drivers/hwmon/dell-smm-hwmon.c                     |  58 +-
 drivers/input/input.c                              |  39 +-
 drivers/macintosh/via-pmu.c                        |  17 +-
 drivers/md/md.c                                    |  56 +-
 drivers/net/wireless/intel/ipw2x00/libipw_module.c |  19 +-
 drivers/nubus/proc.c                               |  12 +-
 drivers/pci/proc.c                                 |  91 ++-
 drivers/platform/x86/lenovo/thinkpad_acpi.c        |  22 +-
 drivers/platform/x86/toshiba_acpi.c                |  84 +--
 drivers/pnp/isapnp/core.c                          |  16 +-
 drivers/pnp/isapnp/proc.c                          |  31 +-
 drivers/pnp/pnpbios/proc.c                         |  19 +-
 drivers/rtc/class.c                                |   3 +-
 drivers/s390/block/dasd.c                          |   2 +-
 drivers/s390/block/dasd_proc.c                     |  27 +-
 drivers/s390/cio/blacklist.c                       |  46 +-
 drivers/s390/cio/css.c                             |   4 +-
 drivers/scsi/BusLogic.c                            |   2 +-
 drivers/scsi/esas2r/esas2r.h                       |   4 +-
 drivers/scsi/esas2r/esas2r_ioctl.c                 | 106 ++--
 drivers/scsi/esas2r/esas2r_main.c                  |  47 +-
 drivers/scsi/ips.c                                 |   2 +-
 drivers/scsi/scsi_devinfo.c                        |  39 +-
 drivers/scsi/scsi_proc.c                           |  75 +--
 drivers/scsi/sg.c                                  |  44 +-
 drivers/tty/sysrq.c                                |   9 +-
 drivers/usb/gadget/function/rndis.c                |  19 +-
 drivers/video/fbdev/via/viafbdev.c                 | 116 +---
 drivers/zorro/proc.c                               |   9 +-
 fs/filesystems.c                                   |   4 +-
 fs/jbd2/journal.c                                  |  33 +-
 fs/jfs/jfs_debug.c                                 |  21 +-
 fs/lockd/procfs.c                                  |  19 +-
 fs/nfsd/nfsctl.c                                   |  41 +-
 fs/ntfs3/super.c                                   |  52 +-
 fs/proc/base.c                                     | 207 +++++-
 fs/proc/cmdline.c                                  |   3 +-
 fs/proc/cpuinfo.c                                  |  10 +-
 fs/proc/devices.c                                  |   5 +-
 fs/proc/fd.c                                       |  79 ++-
 fs/proc/generic.c                                  | 445 +++++++++----
 fs/proc/inode.c                                    | 696 +++++++++++++++------
 fs/proc/internal.h                                 | 163 ++++-
 fs/proc/kcore.c                                    |  26 +-
 fs/proc/kmsg.c                                     |  15 +-
 fs/proc/loadavg.c                                  |   5 +-
 fs/proc/meminfo.c                                  |   5 +-
 fs/proc/namespaces.c                               |   7 +-
 fs/proc/page.c                                     |  62 +-
 fs/proc/proc_net.c                                 |  85 ++-
 fs/proc/proc_sysctl.c                              | 361 +++++++----
 fs/proc/root.c                                     |   1 +
 fs/proc/softirqs.c                                 |   5 +-
 fs/proc/stat.c                                     |   6 +-
 fs/proc/uptime.c                                   |   5 +-
 fs/proc/version.c                                  |   5 +-
 fs/proc/vmcore.c                                   |  19 +-
 fs/seq_file.c                                      |  36 +-
 fs/smb/client/cifs_debug.c                         | 150 ++---
 fs/smb/client/dfs_cache.c                          |  23 +-
 include/linux/filter.h                             |  11 +
 include/linux/kallsyms.h                           |  10 +
 include/linux/module.h                             |  13 +
 include/linux/proc_fs.h                            | 208 +++++-
 include/linux/psi.h                                |   3 +-
 include/linux/psi_types.h                          |   8 +-
 include/linux/seq_file.h                           |  11 +-
 include/linux/sunrpc/cache.h                       |   3 +-
 include/sound/core.h                               |   2 -
 include/sound/gus.h                                |   2 +-
 include/sound/info.h                               |  11 +-
 include/uapi/linux/fs.h                            |  58 ++
 ipc/util.c                                         |  14 +-
 kernel/bpf/core.c                                  |  25 +
 kernel/cgroup/cgroup.c                             |   2 +-
 kernel/configs.c                                   |   7 +-
 kernel/irq/proc.c                                  |  57 +-
 kernel/kallsyms.c                                  | 368 ++++++++++-
 kernel/latencytop.c                                |  15 +-
 kernel/locking/lockdep_proc.c                      |  60 +-
 kernel/module/kallsyms.c                           |  57 ++
 kernel/module/procfs.c                             |  19 +-
 kernel/profile.c                                   |  45 +-
 kernel/sched/psi.c                                 | 118 ++--
 lib/dynamic_debug.c                                |  40 +-
 mm/alloc_tag.c                                     |  75 +--
 mm/slab_common.c                                   |  10 +-
 mm/swapfile.c                                      |  25 +-
 net/atm/proc.c                                     |   9 +-
 net/core/pktgen.c                                  | 273 ++++----
 net/l2tp/l2tp_ppp.c                                |  20 +-
 net/netfilter/xt_recent.c                          |  19 +-
 net/sunrpc/auth_gss/svcauth_gss.c                  |  34 +-
 net/sunrpc/cache.c                                 | 159 +++--
 net/sunrpc/stats.c                                 |  10 +-
 samples/kfifo/bytestream-example.c                 |  18 +-
 samples/kfifo/inttype-example.c                    |  20 +-
 samples/kfifo/record-example.c                     |  21 +-
 sound/core/info.c                                  |  74 ++-
 sound/core/memory.c                                |  45 --
 sound/drivers/opl4/opl4_proc.c                     |  23 +-
 sound/isa/es18xx.c                                 |   6 +-
 sound/isa/gus/gus_dram.c                           |   7 +-
 sound/isa/gus/gus_mem_proc.c                       |   2 +-
 sound/pci/cs4281.c                                 |  10 +-
 sound/pci/cs46xx/cs46xx_lib.c                      |   7 +-
 sound/pci/emu10k1/emuproc.c                        |   8 +-
 sound/pci/mixart/mixart.c                          |  10 +-
 sound/usb/mixer_scarlett2.c                        |   9 +-
 tools/include/uapi/linux/fs.h                      |  58 ++
 .../ftrace/test.d/ftrace/fgraph-retval.tc          |   2 +-
 tools/testing/selftests/proc/.gitignore            |  11 +
 tools/testing/selftests/proc/Makefile              |  11 +
 tools/testing/selftests/proc/config                |  17 +
 tools/testing/selftests/proc/proc-kallsyms-query.c | 248 ++++++++
 .../testing/selftests/proc/proc-pid-setuid-exec.c  | 546 ++++++++++++++++
 tools/testing/selftests/proc/proc-readdir-churn.c  | 333 ++++++++++
 tools/testing/selftests/proc/proc-remove-mapped.c  | 159 +++++
 tools/testing/selftests/proc/proc-remove-polled.c  | 189 ++++++
 .../proc/proc-remove-slow-config-reader.c          | 157 +++++
 .../selftests/proc/proc-remove-slow-reader.c       | 133 ++++
 .../selftests/proc/proc-remove-slow-readlink.c     | 191 ++++++
 .../selftests/proc/proc-remove-slow-sysctl.c       | 215 +++++++
 .../selftests/proc/proc-remove-slow-writer.c       | 209 +++++++
 .../selftests/proc/proc-sysctl-readdir-churn.c     | 152 +++++
 149 files changed, 6342 insertions(+), 2697 deletions(-)
 create mode 100644 tools/testing/selftests/proc/proc-kallsyms-query.c
 create mode 100644 tools/testing/selftests/proc/proc-pid-setuid-exec.c
 create mode 100644 tools/testing/selftests/proc/proc-readdir-churn.c
 create mode 100644 tools/testing/selftests/proc/proc-remove-mapped.c
 create mode 100644 tools/testing/selftests/proc/proc-remove-polled.c
 create mode 100644 tools/testing/selftests/proc/proc-remove-slow-config-reader.c
 create mode 100644 tools/testing/selftests/proc/proc-remove-slow-reader.c
 create mode 100644 tools/testing/selftests/proc/proc-remove-slow-readlink.c
 create mode 100644 tools/testing/selftests/proc/proc-remove-slow-sysctl.c
 create mode 100644 tools/testing/selftests/proc/proc-remove-slow-writer.c
 create mode 100644 tools/testing/selftests/proc/proc-sysctl-readdir-churn.c
