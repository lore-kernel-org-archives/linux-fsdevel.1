Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638651;
	b=vUmqycUcT7UxJuW6elgiX6DI6wSiM+cpTFynzhtpjJvF9+nYz5oOXh9BmM5buCuHv4c9
	 QPOO6TlCGpm7FXAERLYgSQ/X9JnNRFSeT/SWLq5Myoc6Rcqx194CDykw9uHZLl4+M4IWN
	 0fnHko4SpTpbawTEW3MgMezxqlB9HOgnV2bP4H15AxIv01xKQ5kfAgeyeeNuFVu+iHLoF
	 uclZdq0XXr+TbMNE10m2ssBkophmpjAv2+ORYlPBw2hMW3yD/fk1ngSQX3cY4OdViPxF8
	 qC4U5J801ryN8melL1tqz2o+XgT6/zXaCZZ+ROyq1bxDU0qMm9dDTBQHgbCt+/s64kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638651;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7PRWbG5NyiO8BRHAsKP/xmNiFKoi6Be+upwATcgM55Q=;
	b=MCGyRJlqxkdetwQMb1yeW5zwCoCDLbJkCzs13BnX5PHhVa0hjNr2F0lus4n+q6ZsG/UA
	 dJNBlW7wUdk8IWS3L47kmPz8q/QUaUY7pyNMLMPOCSldb6acAUNdzE/kuEZthMzmk5Qng
	 1jCbEUhykaSGIeKr2M06rf79mmUPL8QiAXEcKuBFsA9pLko7IAvzUPLTu3LlM86m7LdLm
	 5Unv9vm0ikgpMLyIsrjLZ7boNqY9WzOzV6s/WkgDPxXwziXOvMt0arFC0KUvrV4fXIY3u
	 VGJQ0kFjvGqthwQY4M5UZfY8G/cUgjv+Wt8r9m1Ld8ymxU+Pjhxv8ftZUqFtXRX09Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGNFjNNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E74606A31D;
	Mon,  7 Dec 2026 10:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGNFjNNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1A731F00A07;
	Mon,  7 Dec 2026 10:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638650;
	bh=7PRWbG5NyiO8BRHAsKP/xmNiFKoi6Be+upwATcgM55Q=;
	h=From:Subject:Date:To:Cc;
	b=fGNFjNNpfNQDV+qzc5qO9eyphDDejYKWVr1m5h8BiuSdN/iZtUsCTuVfRvnPwns1W
	 qud3gMOHZws4E8T2ez3NI8W8GQ2FEqUzGi8WNZPVvp00pPjrSIC5bsQ6RvnnXiWEEa
	 uh07HP4zk0A/NfI0j5WKBEc4ruh6CqCCN7vG4Uo+1VYSI+7vaQQ77j5p2XnTNWHcCB
	 zczQK6vpZFyXNurnndKUiB9rqpuamLanQmCUR0riYJEu2uiVD0GVnhvQJYOfr5rShe
	 5xie0C8BUiNHvjxESuvZt6um/bI+zhiZpR+vnG6ZRSPkuCA+ZjRJo8ibbDDKVtMGpj
	 ACLifJlDe3nlg==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 0/3] fuse: allow to refuse mounts from user namespaces
Date: Mon, 07 Dec 2026 11:17:01 +0100
Message-Id: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1XMQQ6CMBAF0KuQWdsGmorRqxhj2jJI1RQyAwoh3
 N2OrlzM4k/+fyswUkSGU7EC4Sty7FMO1a6A0Ll0QxWbnMGUpq5MeVDvnh6qnRhVPkp85YXD+FR
 ub5tjQLS1t5DXA2Eb5698vvwyT/6OYRROGt5lxJNLoZOXwFpg/QdrqcG2fQC2QpJ7qgAAAA==
X-Change-ID: 20261207-work-fuse-userns_sysctl-a54d9cee46b4
To: linux-fsdevel@vger.kernel.org
Cc: adrianvovk@gmail.com, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, Jeff Layton <jlayton@kernel.org>, 
 Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
 linux-doc@vger.kernel.org, fuse-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5698; i=brauner@kernel.org;
 h=from:subject:message-id; bh=kjahqyoT1naYJLfjkMRWQ9dgDRlQPuz+J3p4ofFp124=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFoevaDah5KawjTo3C1eypx/pq7ZnFZeMkkS7g
 0PyqvT+/aiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxaHrwAKCRCOsFbVPuyx
 Lf/MD/9ZZcKBd6ciCidje9pF5pIBgj2Tgxgbk6s6Kf0SJef5luDlDq+mi/RI4Q/bVIo04cm9yJ0
 9+CixtugLdhczEwigBRyYqu0I76Wn2grnl39gmqtjQLCP5vvIKHnXO9KCX2pOuIQ6HN6GCsTVGE
 uI3aTg1AK6xS1n1vr/pss81ETXsTD/jz9s3mXk4MlXZRkbghPycOmBCkQ4P4UpOe2rBc2/8WIV+
 c3h1stm6QbPaEB+ztYZMSe2wMqDL9RC4jYzw3fYDIpKI7I1sJ7vPOicoLVSdq9gwmo/Ds6AStIE
 1us+UVzusid8EZ1Q1lTtlXcTIXc7d1cWwCHY96eZSqvzwXOlTSDit3vk64ADugKIQQzuTUqHfqL
 ZaiV7ohsuPmuLcZ1uS+FlPiMLPyfQAYe+ROcGjVetXrNcHYuYlX7vsEXABBbOgIlCElqzVui0y6
 Eic5xQ4Iw2h+2spx6QZfb/L2/gf/CwJ5Z6EMD0Z5ytYz8ZyZLfRf3Dy3YjL37iu6p6ou0PB7daX
 qSmUhoDKlsIDJlim00Lp8r9Be1BjrJblpQwx2ZRuc1KDZA721btJipXZck1UsHEBiRt539QRDZu
 kIoCLxXF1azhdm8sHAE9cZKRly9Lvhd05PCP0ArtoW72PvJl2IZxDkZ7IYudhGPgryTlvWGKLVT
 hxOHzKlLREFZalg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Unprivileged fuse servers are being used to stall, wedge and deadlock
core parts of the system and of the kernel itself. This isn't a trickle
of reports anymore. It's a flood.

Since 4ad769f3c346 ("fuse: Allow fully unprivileged mounts") anyone who
can create a user namespace can mount fuse and run a server that simply
never answers. Every task that touches one of its files then waits for
as long as the server likes. That's the whole trick and it keeps being
reused against more and more parts of the system:

- systemd's security tracker is "keeling over" from reports of fuse
  file descriptors being sent to system services (cf. [1]). Closing
  such a file calls into the fuse server and the service hangs until
  the server answers. systemd is now asking the kernel for ways to stop
  fuse files from being sent in the first place.

- We keep fixing kernel locks that are held across user copies one lock
  at a time because fuse-backed memory can hold them indefinitely, e.g.,
  a3fdd924d88c ("net/smc: fix sleep-inside-lock in __smc_setsockopt()
  causing local DoS") and 43c973a0887d ("can: raw, isotp: copy socket
  options outside of lock_sock()"). This is whack-a-mole.

- Suspend fails because tasks waiting on a fuse server refuse to freeze.
  It doesn't even take a malicious server. One report has logind
  retrying suspend every ~100 seconds for six hours with the lid closed
  because an rclone server was waiting on the network (cf. [2]).
  14cbb72d7595 ("fuse: use freezable wait in fuse_get_req()") was an
  earlier round of the same problem.

- sync(2) waited forever on a server that doesn't answer writes until
  we taught writeback to not wait for fuse at all (f9a49aa302a0,
  76f9377cd2ab). FUSE_SYNCFS is only sent to privileged servers because
  an untrusted one "can use it to stall sync() indefinitely"
  (989db66818a4).

- Folios a fuse server never lets go of block page migration,
  compaction, CMA and memory hotunplug. David's conclusion was that "we
  should advise people from not using unprivileged FUSE if they care
  about any features that rely on page migration or page reclaim"
  (cf. [3]).

- On a system with hung_task_panic set a non-privileged user can panic
  the machine by tripping the hung task detector with a stuck fuse
  server (cf. [4]).

- It's the go-to primitive for widening race windows in exploits.
  userfaultfd was locked down for exactly that reason, first with
  vm.unprivileged_userfaultfd and then with UFFD_USER_MODE_ONLY, whose
  commit already calls fuse "similar to userfaultfd in this respect".
  Since then the advice is "if you can create unprivileged user
  namespaces, you can still use FUSE to get an equivalent effect"
  (cf. [5]).

This is not acceptable. Not without giving userspace a way to say "I
don't want unprivileged users to run fuse servers on this system". And
right now there's no such way.

Request timeouts don't solve this. They're off by default, they can't
be made universal because there's no good general timeout value (cf.
[6]), and they don't cover everything. Fixing every kernel lock that can
be held across a fault on user memory doesn't scale either. We'll keep
doing that where it makes sense but we also need a switch.

So this adds fs.fuse.userns_mounts_disabled:

0: Mounting fuse from a non-initial user namespace is allowed. That's
   today's behavior and stays the default.

1: Mounting fuse from a non-initial user namespace is refused. The
   admin can switch back to 0.

2: Same as 1 but locked. Every write that would change the value fails
   until reboot.

Various distros are reconsidering +s on fusermount3 too. Installing a
setuid helper is a decision a distro or an admin makes. A user namespace
mount isn't - not without turning user namespaces off completely which
sucks. It needs no helper at all and it's what's available in every
rootless container. With this series the admin gets to make that
decision too.

[1]: https://lore.kernel.org/r/CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com
[2]: https://lore.kernel.org/r/179455883014.1731541.16877509095558539853@free.fr
[3]: https://lore.kernel.org/r/1577c4be-c6ee-4bc6-bb9c-d0a6d553b156@redhat.com
[4]: https://lore.kernel.org/r/CAMHPp_SwH_sq9vCHMyev6QJbtGFkNL5fpX3ZXSHLF4zz0T3_+w@mail.gmail.com
[5]: https://googleprojectzero.blogspot.com/2021/10/how-simple-linux-kernel-memory.html
[6]: https://lore.kernel.org/r/CAJfpegv_qh6u+GSFuPp8-PDXLoAqVWwz+kkwXv_zsxyL1PnkPA@mail.gmail.com
[7]: https://lore.kernel.org/r/CAOssrKf+d3PcHxT-GTfpESONywk9kFanmnzrX4EN=1XUpizFsg@mail.gmail.com

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (3):
      fuse: allow to refuse mounts from user namespaces
      fuse: allow to set fs.fuse.userns_mounts_disabled at boot
      selftests/fuse: add tests for fs.fuse.userns_mounts_disabled

 Documentation/admin-guide/sysctl/fs.rst            |  25 +
 fs/fuse/Kconfig                                    |  17 +
 fs/fuse/cuse.c                                     |   6 +-
 fs/fuse/fuse_i.h                                   |  12 +
 fs/fuse/inode.c                                    |  39 +-
 fs/fuse/sysctl.c                                   |  41 ++
 .../testing/selftests/filesystems/fuse/.gitignore  |   1 +
 tools/testing/selftests/filesystems/fuse/Makefile  |   1 +
 .../filesystems/fuse/fuse_userns_mounts_test.c     | 514 +++++++++++++++++++++
 9 files changed, 654 insertions(+), 2 deletions(-)
---
base-commit: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
change-id: 20261207-work-fuse-userns_sysctl-a54d9cee46b4

