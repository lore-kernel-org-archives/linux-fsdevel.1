Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892132;
	b=HYLg+FDXzBBBP2553yEpo73acB5SJFnIdHXLIBbPsqQq6xw6d/33Wxnh7gbQpeoy7Iv9
	 qDkR2CtaT7eGzPdUqVUN2mcRGvpN5fW1D7j/3QY5D33ZeYRWXafzwHvRGdpNmv2ncuCwd
	 b4PfAAgc7diaKEIhyTMXTg7xsyev6lQIHh+lSUE8z/fwNXx3o7Xbx9ZTTsqC6VE+r3ImC
	 HXRKkaUKpGxyI2znoWJ/b1CPTR0e0dEyvR3KI5aMIoMnX0dHDyZTKvAioYi5IWlufYoOX
	 B1G8bzJr6OYiA09NGCFOVGteEL7As5etAlnGY7ibxL2Dlgxt+9/Kgsgi2uHLwJQaaoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892132;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gNUuCFJ7tOmECI2h4m95ZbZb12jzpGCu+XfF1PT9Nlc=;
	b=sgQqyBx5N0eVfkMe/OaOSeOck2j7I/zd/tVra6eoTUQ0Xm2xeoBpciLlYJZ4XPuLf7dl
	 iNx9+PTdecCLIWihSFfo13lohE6MEFpjDzkt9eaV+tjKqTtbE9he4sIIBWOndSsK9yyms
	 a8tDsTIOre9Pq9+Vp4r0vExt9of8Q4rlPPo55OAA9A7GafErV6HC5rgJzU1cuI1vOkq/Z
	 rrtp9AAYfs1CG3u+JxnybCupNjYwruAqtfEZXBnYaknuuw5/ePqoz0D8brje+58mvhuka
	 E6y65cgDWBoHZUd5BI+jmD7Dta0x8DJ8XmyQTIcbZncg7CKsJSCVKtLW2w4YOAfW+jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I669+2WX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A935606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I669+2WX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149D21F000D9;
	Mon, 21 Dec 2026 22:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892132;
	bh=gNUuCFJ7tOmECI2h4m95ZbZb12jzpGCu+XfF1PT9Nlc=;
	h=From:Subject:Date:To:Cc;
	b=I669+2WX9CUAOypgJvav5BnpMOQvA47QPNnVQ8Qfl1gEwnwuhVEr/JHyVAG1+sgR+
	 4WVY7VrcPKgznIfoNLziZSzOKcHh1WaL7oQH7XqJbGZFslM2sMTiCoIEq5NZ+VtzAA
	 b6WPcLdinPqPqh3bozzw5rQ/UeX82AGwMBmvHVG6jXOE9Rgy1cbM0wceDy1Mb3Bxtq
	 CVIs+SI+Nq75q7/o6jeegp5KWJCtr5BkcIHi2TA3ICg4IGTm6fCYBQLeP+XILzDDKG
	 Rf6T6p0aOAwKi4eFa424OmaFxUTgzLYx1UkINop4cluEinnsAIiOgFhbXYc0L2vETZ
	 lazRqxEAknH9g==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC 00/30] dcache: scale the reference count
Date: Mon, 21 Dec 2026 23:26:19 +0100
Message-Id: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMzQ7CIBAE4Fdp9uw2QIxBryY+gFfjAehqVyM0g
 H9p+u6CHGcy882QKDIl2HUzRHpx4uBLkKsO3Gj8lZCHkkEJtZFKanyHeMeBfI5fNDk82KFzRHY
 r10ILDeU4Rbrw54+e4HjYw7mV6Wlv5HLl6syaRGij8W6sVYX7BvcN7usCluUHsSwmFKUAAAA=
X-Change-ID: 20261218-work-dentry-atomic-cceeb9140808
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=19876; i=brauner@kernel.org;
 h=from:subject:message-id; bh=mPuMn5QuMJuu534xC8rRdGvqJHLqMrwtuO9n5YzJPAk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKafobIoL7ot51sMUNsIn+D6ZZTv/wd+i4yRGC
 SlWac0DcaSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn6AAKCRCOsFbVPuyx
 Le+XD/9jd2vyg4r9upNSAsYq8CnznAsdwSL4VgrbyhLCtC5Rs1EN8/9zvLh57kEo3u0nTTEX5xg
 TH637vj2mUbbe/f9jQS3q2egtAP5/c8Mbn6Sw7Ddg5Zw7S979qm3KTbtYgynIzGdRwdpKDerkxi
 gB+u5A8fAy7BJruj/YdPp1yFKaAOhRAfxQeYHbenZKHAIp9SF6E1UkBsZHebIxZQCllop7va5o9
 8wWIdaoHvNhw2LlRiJ6o0fVc9k84pY/gFvEyePj/rVB+raYAUHCwuX6kXfrsWXBepQzvgTudLsr
 RYes84qWUIzfhVb33t9AWy3sFGQGWCm+5ACFASjTVfMiaGYHMdgRm4dmEjp7EcybaISwBa+M1za
 CL6ok62ZuSgSHXcMKtv24Pydo4Y10yr/sJqfHptpxGRzXdDOKuezRD133et6PKkyBDxJvlQKan5
 JBREq3SDwJ4IuTgOpz5ACgfAz+IT6aMqRp4zFLGdzxbWwCsEKGxsxhd+0On/7pNRjRGyKWqnsw7
 5wb9PVWZnlqjbhH+3rLkr6OAKQJTTkASunqp3YydXvppyOUqYwiooLS2Vsd12Kf85UDQyZBxNfN
 5r2/jPtSQOsRiIelibjDvkzhBt9BVxJZ977Lt+8XnLuMUG8MmPk6YC42vekkpzyltF0f6PpZ6C+
 hMI4woTaYjI9lJw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Linus,

So, I have one more thing I have been working on for a bit. I know it's
merge window and close to the holidays but I really wanted to get this
out before. All performance measurements just finished today.

This looks big, it isn't. The first part of the series just removes the
remaining users of d_time in struct dentry. Work that was started years
ago but was never finished.

The meat of the reference count is:

[PATCH 28/30] dcache: switch to an atomic reference count

We've known for a long time that lockref isn't just a scaling bottleneck
but also that it is easy to overflow. Both points recently came up
again.

I went away and worked on a reference count model based on what I did
for file_ref. file_ref scales well and has held up well. file_ref now
even has a formal model attached to it that proves it does the right
thing. Same as for this reference count here.

Numbers first (detailed numbers and a lot more metrics below):

Here is how many times faster than the lockref this is with one
process per CPU on the same file or directory:

                                    EPYC 9754   Xeon 6975P-C   Graviton4
    stat()                               2.0x           3.2x        1.7x
    open(O_PATH), close()                2.1x           4.1x        1.5x
    open(), close()                      1.3x           1.9x        1.1x
    stat() next to create+unlink         2.2x           3.9x        1.7x
    stress-ng chdir                      1.7x           4.2x        2.0x

I've been testing this on

* AMD EPYC 9754 with 256 CPUs
* Intel Xeon 6975P-C with 192 CPUs
* Graviton4 with 192 CPUs

with one process per CPU calling stat() on the same file and I
consistently get a 50% improvement on the EPYC, almost 70% on the Xeon
and more than 40% on the Graviton4. Processes that each call stat() on a
file of their own and a single process don't change or get slightly
faster (cf. [2]).

Ok, now a really quick explanation:

It's file_ref for dentries with one addition.

The count is an atomic_long_t next to ->d_lock. >= 0 is the number of
references. A get is an unconditional increment and a put an
unconditional decrement and both only look at the result afterwards.
Neither of them looks at ->d_lock anymore. Everything that isn't a
plain number of references is negative so the fastpaths only check the
sign. Dead is a value in the middle of a dead zone so a late increment
can't move it out of there. Just like file_ref.

The addition is freezing (instead of file_ref's saturation). The dcache
relied on ->d_lock keeping the count stable and that's gone. What
->d_lock still guarantees is that a dentry can't die while you hold it.
A caller that needs more than that sets the sign bit with ->d_lock held:

        count = atomic_long_fetch_or(D_COUNT_FROZEN, &dentry->__d_count);
        /* ... */
        atomic_long_fetch_andnot(D_COUNT_FROZEN, &dentry->__d_count);

While the bit is set a lockless get or put sees a negative count and
takes ->d_lock in its slowpath. The count below the bit keeps counting.
So if you freeze and see 1 you hold the only reference until you
unfreeze. And if you see 0 no one gets a reference until the count is
unfrozen or the dentry is marked dead. That's how a dentry is killed.

Only a few places need that. The count is never left frozen when
->d_lock is dropped.

On 64-bit the count can't overflow anymore. struct dentry stays at 192
bytes because the series removes d_time first.

Here are all of the numbers. The first number in a line is the time of
one operation without this series in ns. The second one is the change
with the first 11 patches which remove d_time and the third one the
change with the whole series, both with their standard error. A negative
change is faster. A change that is smaller than two standard errors is
marked as "level". stress-ng's numbers are per bogo operation. Each
kernel was tested with four different code layouts.

AMD EPYC 9754 with 256 CPUs, each kernel tested 8 times after a fresh
boot:

                                  base      d_time            this series

  a single process:
    stat()                        1669      level             -2.47% +- 0.32 (better)
    stat(), 36 character name     1682      level             -3.24% +- 0.53 (better)
    open(), close()               3002      level             -1.51% +- 0.25 (better)
    open(O_PATH), close()         2758      level             -2.80% +- 0.77 (better)
    open(/proc/self/fd/N)         4311      level             -4.41% +- 0.51 (better)
    create, close(), unlink()    11057      level             -2.12% +- 0.21 (better)
    pipe(), close()               5910      level              level
    lmbench stat                  1409      level             -3.31% +- 0.44 (better)
    lmbench open                  2859      level             -1.64% +- 0.31 (better)
    will-it-scale open1           2825      level              level
    will-it-scale unlink1         9991      level             -2.71% +- 0.32 (better)
    stress-ng link              224.1M      level             -2.30% +- 0.20 (better)

  256 processes on the same file or directory:
    stat()                       24445      level            -50.27% +- 0.34 (better)
    open(O_PATH), close()        51253      level            -51.86% +- 0.25 (better)
    open(), close()              28803      level            -23.64% +- 4.61 (better)
    stress-ng chdir             5.354M      level            -42.34% +- 1.91 (better)

  64 processes on the same file:
    stat()                        7110      level            -27.96% +- 0.36 (better)
    open(), close()               9958      level            -17.32% +- 2.22 (better)

  256 processes, half of them stat() a file and the other half create and
  unlink files next to it:
    stat()                       13366      level            -55.16% +- 2.20 (better)

  256 processes, each on a file of its own:
    stat()                        2233      level             -2.38% +- 0.31 (better)
    open(), close()              12744      level              level
    will-it-scale open1          49.72      level              level
    will-it-scale unlink1         9337      level              level
    stress-ng link                100M      level              level
    unixbench spawn               8631      level              level

  64 processes, each on a file of its own:
    stat()                        1673      level             -2.55% +- 0.35 (better)
    open(), close()               5119      level              level

  a kernel tree, in seconds:
    tar xf                       2.576      level             -0.60% +- 0.16 (better)
    rm -rf                       1.037      level             -1.18% +- 0.39 (better)
    du -s                       0.3496      level             -1.51% +- 0.20 (better)
    du -s, 256 at once          0.5962      level             -1.42% +- 0.35 (better)
    read 1 byte of every file    1.126      level             -0.96% +- 0.20 (better)
    make -j256                   48.82      level              level

Note that without this series 256 processes on the same file sometimes
take 5 to 7 times as long as usual. That was 1 of the 8 times for
stat() and 2 of the 8 for open(). They are not in the numbers above. I
haven't seen this with the series at all. I suspect this is a lockref
misbehavior.

Intel Xeon 6975P-C with 192 CPUs, each kernel tested 8 times after a
fresh boot:

                                  base         d_time          this series

  a single process:
    stat()                       364.9      level             -1.20% +- 0.60 (better)
    stat(), 36 character name    371.3      level             -1.63% +- 0.46 (better)
    open(), close()              585.2      level              level
    open(O_PATH), close()        539.0      level             -1.79% +- 0.41 (better)
    open(/proc/self/fd/N)        832.6      level             -2.74% +- 0.59 (better)
    create, close(), unlink()     2474      level              level
    pipe(), close()               1139      level              level
    lmbench stat                 322.4      level              level
    lmbench open                 542.4      level              level
    will-it-scale open1          523.0      level             -1.37% +- 0.41 (better)
    will-it-scale unlink1         2197      level              level
    stress-ng link              68.33M      level              level

  192 processes on the same file or directory:
    stat()                       65237      level            -68.47% +- 2.83 (better)
    open(O_PATH), close()       192000      level            -75.86% +- 8.97 (better)
    open(), close()              64612      level            -48.28% +- 8.94 (better)
    stress-ng chdir              13.7M      level            -76.33% +- 2.73 (better)

  64 processes on the same file:
    stat()                       11667      level              level
    open(), close()              13920      level              level

  192 processes, half of them stat() a file and the other half create and
  unlink files next to it:
    stat()                       53178      level            -74.19% +- 3.12 (better)

  192 processes, each on a file of its own:
    stat()                       590.7      level             -1.85% +- 0.47 (better)
    open(), close()              23630      level              level
    will-it-scale open1          119.2      level              level
    will-it-scale unlink1         4875      level              level
    stress-ng link               60.5M      level              level
    unixbench spawn               6673      level              level

  64 processes, each on a file of its own:
    stat()                       366.8      level              level
    open(), close()               8793      level              level

  a kernel tree, in seconds:
    tar xf                      0.9274      level              level
    rm -rf                      0.3272      level              level
    du -s                       0.1193      level              level
    du -s, 192 at once          0.2298      level              level
    read 1 byte of every file   0.3421      level              level
    make -j192                   24.64      level              level

On the Xeon one of the 8 times for open() on the same file took twice
as long as usual without this series. It isn't in the numbers above
either.

Graviton4 with 192 CPUs, each kernel tested 8 times after a fresh
boot:

                                 base       d_time             this series

  a single process:
    stat()                       619.0      level              level
    stat(), 36 character name    630.5      level              level
    open(), close()              988.7      level              level
    open(O_PATH), close()        906.7      level              level
    open(/proc/self/fd/N)         1350      level              level
    create, close(), unlink()     3487      level              level
    pipe(), close()               1799      level              level
    lmbench stat                 559.6      level             -0.92% +- 0.46 (better)
    lmbench open                 915.2      level              level
    will-it-scale open1          851.3      level              level
    will-it-scale unlink1         3223      level              level
    stress-ng link              89.34M      level              level

  192 processes on the same file or directory:
    stat()                       28136      level            -42.41% +- 1.21 (better)
    open(O_PATH), close()        44686      level            -34.69% +- 0.66 (better)
    open(), close()              32303      level            -12.37% +- 3.73 (better)
    stress-ng chdir             3.671M      level            -50.08% +- 1.63 (better)

  64 processes on the same file:
    stat()                        9272      level            -43.36% +- 0.99 (better)
    open(), close()               9598      level            -25.21% +- 6.37 (better)

  192 processes, half of them stat() a file and the other half create and
  unlink files next to it:
    stat()                       15261      level            -42.37% +- 0.96 (better)

  192 processes, each on a file of its own:
    stat()                       618.8      level              level
    open(), close()              15964      level              level
    will-it-scale open1          83.00      level              level
    will-it-scale unlink1         8017      level              level
    stress-ng link              56.38M      level              level
    unixbench spawn              15119      level              level

  64 processes, each on a file of its own:
    stat()                       622.1      level              level
    open(), close()               5172      level              level

  a kernel tree, in seconds:
    tar xf                       1.129      level              level
    rm -rf                      0.4265      level              level
    du -s                       0.0886      level              level
    du -s, 192 at once          0.2120      level              level
    read 1 byte of every file   0.2241      level              level
    make -j192                   27.97      level              level

Apart from that will-it-scale, lmbench, stress-ng, unixbench, and a
kernel build don't change.

The reference count of a dentry is an int that shares a 64-bit word with
->d_lock in a lockref. That has two problems.

The first one is that it can overflow. Every open file holds a
reference to its dentry and so do mounts and a few other things. On a
machine with enough memory it is possible to take 2^32 references to the
same dentry. At that point the count is back where it started while all
of the references are still held and the dentry gets freed while it is
still in use.

There are a lot of ways to take references to the same dentry:

- open() the same file over and over. That's about 1TB of files and
  half of that on NFS and overlayfs where an open file holds two
  references.
- Mount the same directory over and over. That's about 1.7TB of mounts
  in a user namespace.
- Add the same directory as a layer to an overlayfs fscontext. A single
  fscontext takes it 500 times. That's about 150GB in a user namespace.
- Write export keys for the same path to
  /proc/net/rpc/nfsd.fh/channel. Root in a user namespace that owns a
  network namespace can do that. That's about 500GB of memory that
  isn't accounted.
- Queue fanotify events for the same path with FAN_UNLIMITED_QUEUE or
  register the same path as a fuse backing file over and over. Both
  need CAP_SYS_ADMIN.
- shmat() the same segment, open /proc/<pid>/mountinfo, connect() to
  the same unix socket, or mmap() a file on overlayfs and close() it
  again. They all hold on to a path and they all need more memory than
  a file.

The second one is that it doesn't scale. A reference is taken and
dropped with a cmpxchg loop on the whole word which only works as long
as ->d_lock isn't held. As soon as someone takes ->d_lock everyone who
wants a reference or wants to drop one has to take ->d_lock as well.

[1]: https://lore.kernel.org/r/20261213124433.1477416-1-dan.aloni@vastdata.com
[2]: Note that all three machines have AppArmor enabled. With AppArmor
     every open() takes a reference to the label of the task and all
     processes share the same label. So with one process per CPU the
     numbers for open() mostly show that reference count.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (30):
      vboxsf: set the timestamp of the root dentry
      kernfs: store the directory revision in d_fsdata
      cgroup: update outdated comment about d_fsdata
      vboxsf: store the dentry timestamp in d_fsdata
      nfs: don't set a verifier on root dentries
      nfs: block revalidation with DCACHE_PRIVATE
      nfs: add helpers for the data in d_fsdata
      nfs: bump the directory cookie in steps of four
      nfs: store the directory verifier in d_fsdata
      Documentation: filesystems: stop mentioning d_time
      dcache: remove d_time
      dcache: move the locked part of fast_dput() out of line
      dcache: add dget_not_dead()
      dcache: use dget_not_dead() in dget_alias_ilocked()
      dcache: use dget_dlock() where references are taken by hand
      dcache: let d_count() return the number of references
      dcache: use d_count() to read the reference count
      dcache: add d_dead() and d_idle()
      dcache: use dget_not_dead() in dget_parent()
      dcache: split dentry_unlink_inode()
      dcache: add d_lock_frozen() and d_unlock_frozen()
      afs: freeze the reference count in afs_unlink() and afs_rename()
      ovl: freeze the reference count in ovl_lookup_positive_unlocked()
      fuse: freeze the reference count in fuse_dentry_tree_work()
      smb: freeze the reference count in __cifs_unlink()
      nfs: freeze the reference count in nfs_unlink() and nfs_rename()
      erofs: add missing lockref include
      dcache: switch to an atomic reference count
      dcache: add KUnit tests for the reference count
      dcache: don't take rcu_read_lock() in fast_dput()

 Documentation/filesystems/fuse/fuse-caches.rst |   8 +-
 Documentation/filesystems/orangefs.rst         |   4 +-
 Documentation/filesystems/path-lookup.rst      |  26 +-
 Documentation/filesystems/porting.rst          |  32 +
 fs/Kconfig                                     |   9 +
 fs/afs/dir.c                                   |  15 +-
 fs/autofs/root.c                               |   2 +-
 fs/ceph/dir.c                                  |   8 +-
 fs/ceph/inode.c                                |   2 +-
 fs/ceph/mds_client.c                           |   6 +-
 fs/configfs/dir.c                              |   2 +-
 fs/dcache.c                                    | 364 ++++++++---
 fs/erofs/zdata.c                               |   1 +
 fs/fuse/dir.c                                  |   4 +-
 fs/kernfs/kernfs-internal.h                    |  10 +-
 fs/libfs.c                                     |   4 +-
 fs/namei.c                                     |   6 +-
 fs/nfs/dir.c                                   | 186 ++++--
 fs/nfs/getroot.c                               |   5 +-
 fs/nfs/internal.h                              |  82 +++
 fs/nfs/namespace.c                             |   2 +-
 fs/nfs/unlink.c                                |  54 +-
 fs/orangefs/namei.c                            |   2 +-
 fs/overlayfs/namei.c                           |   7 +-
 fs/smb/client/inode.c                          |   6 +-
 fs/tests/.kunitconfig                          |   1 +
 fs/tests/dcache_kunit.c                        | 807 +++++++++++++++++++++++++
 fs/vboxsf/dir.c                                |   2 +-
 fs/vboxsf/super.c                              |   1 +
 fs/vboxsf/utils.c                              |   5 +-
 fs/vboxsf/vfsmod.h                             |  16 +
 include/linux/cgroup-defs.h                    |   6 +-
 include/linux/dcache.h                         | 345 +++++++++--
 include/linux/nfs_fs.h                         |   6 +-
 include/linux/nfs_xdr.h                        |   2 +
 35 files changed, 1774 insertions(+), 264 deletions(-)
---
base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
change-id: 20261218-work-dentry-atomic-cceeb9140808

