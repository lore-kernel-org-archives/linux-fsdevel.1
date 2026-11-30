Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053933;
	b=Mxltkq0mVy9EJmTW46sFEhZBXOhwVW3ZxvNyvqtXcwbzHU5QDGIoZ2VvZG2kRXd3cMj9
	 wYH4CBwI36CnCov8y6VNaBWv5+f14RcVjxi75SDeslaiCeQiy217XF6pUfQD/NlmIztfQ
	 fjD7NzfpzDlmx32QYGMlXRSDT87gpQAZun/g2il4D+pZTDykoGUuLt5XirO8DBI4X8u8x
	 6Z5WoT/atiFqWo5P1lUYh4+fvabj2bE5VCCx8d/6F6Uiqiy4A0s481ZY1CQaTaZcXiII9
	 AjQbj9NmmNoy0Drp6pxQZoLOPH0Az+ZdOL71F0rtRFbcDE25JizHbSO+xLJoD16gR1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053933;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bd3fh8sS/JV3Wqgi0affI3pBjXIq/1O4fN02FAKjLUg=;
	b=40/3hb9qSc5jfXPIYTCOd8i0f0Rq39HJLtqrWm8izlVMx8SbD5h1s+ErTVMQPqE38k6l
	 Y/FfNP6DGQuKEaI4q8qWJgMiMRB0Sdl4NPQkyl4nvtHo4hiYrMxEJjxYO86AhXEnIz4hg
	 44C0stIzW7G563Uh36zEDnyICfOo7BbVALsAlny6gV1O8Etq4yEwACtcbcOkcqw0wgIIP
	 8RSwEeaUoujfnUBH9gx44ZjvgVAi4qbyXhDD6IJ9z/O+mcQrPie2sIa98pE3o2k+Voy9L
	 rl4/OSV+hQC5cRUTkeP+Yeg7vDQk5eqQ8z8kXBroixMvj7MhjvP4bYL3W1oQ6njtfmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="To/VmmCn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D58606A335;
	Mon, 30 Nov 2026 15:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To/VmmCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4D71F00A22;
	Mon, 30 Nov 2026 15:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053933;
	bh=bd3fh8sS/JV3Wqgi0affI3pBjXIq/1O4fN02FAKjLUg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=To/VmmCneCwvrejLE5/O+zASOzPv8NhdMR3/UVddAUGtAzCCoimkPbDu2HUAFCMug
	 CwrE7R+295aE0GwL+gtFp0uIMAE9kJXzCmnXGxWzYPgBSGDU6U8d/CWBxZmion/XjY
	 O4gqg/vEon+i+JlNqKL3qYF1yvMgLGLdzfGyiQqZJrwg2a7Z4g/gne4PIRVzwZD/dv
	 FjH9twineGIZMjYlD1PttpWpyclcUnBx83E0xLOsW15rZZQ91a53zcezf5PkI5TX6C
	 9u1PjQN1dPqlAYrRO88gFBRyviS1G20hCiiolVEMrZPwlifZUWDe6qOEtKVKvTJCmp
	 DEOduaUSURGRw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 30 Nov 2026 16:51:40 +0100
Subject: [PATCH 4/4] xattrat: accept empty O_PATH file descriptors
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
Message-Id: <20261130-work-xattr-at_fdcwd-misc-v1-4-ab8a1727f992@kernel.org>
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Andreas Gruenbacher <agruenba@redhat.com>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 =?utf-8?q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=2779; i=brauner@kernel.org;
 h=from:subject:message-id; bh=XF6B0JU8vMPCh6ir0UKHbtF1roW3GvDX8B4qaM2TT0Y=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzzp7D91Dz2aJZNusjtrQ2zWj88W/q6ax5TjX32FO6i
 jK2TtD61FHKwiDGxSArpsji0G4SLrecp2KzUaYGzBxWJpAhDFycAjCR33sZGT7w6H+OzOUw/K13
 9YregkPL2qZHr9y/K8FSVr1I+3fcQ21Ghp8LrXf2pPxv7XBLne16zuNVismTWssOZzVjuzOtYgG
 c/AA=
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

From: Andreas Gruenbacher <agruenba@redhat.com>

Currently, the setxattrat(), getxattrat(), listxattrat(), and removexattrat()
system calls fail with -EBADF when dfd is an O_PATH file descriptor, pathname
is an empty string or NULL, and the AT_EMPTY_PATH flag is set in at_flags.
This is inconsistent with the behavior of other system calls like fstatat() and
fchmodat() which do accept O_PATH file descriptors, so change the *xattrat()
system calls to accept O_PATH file descriptors as well.

In environments where /proc is available, operations on O_PATH file descriptors
can also be carried out by using "/proc/self/fd/<dfd>" as the pathname, so from
a security standpoint, this is a relatively insignificant change.

We stick with the existing practice of leaving the behavior of the fsetxattr(),
fgetxattr(), flistxattr(), and fremovexattr() system calls unchanged: those
will still reject O_PATH file descriptors.

Christian Brauner <brauner@kernel.org> says:

The f*xattr() system calls don't go through the *xattrat() helpers
anymore. So the helpers can simply use CLASS(fd_raw) and the
fd_maybe_raw class isn't needed.

Signed-off-by: Andreas Gruenbacher <agruenba@redhat.com>
Link: https://patch.msgid.link/20260722151023.1308069-1-agruenba@redhat.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/xattr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/xattr.c b/fs/xattr.c
index 0c59dfcbe6958..1866618ecf723 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -725,7 +725,7 @@ static int path_setxattrat(int dfd, const char __user *pathname,
 
 	CLASS(filename_maybe_null, filename)(pathname, at_flags);
 	if (!filename && dfd >= 0) {
-		CLASS(fd, f)(dfd);
+		CLASS(fd_raw, f)(dfd);
 		if (fd_empty(f))
 			error = -EBADF;
 		else
@@ -884,7 +884,7 @@ static ssize_t path_getxattrat(int dfd, const char __user *pathname,
 
 	CLASS(filename_maybe_null, filename)(pathname, at_flags);
 	if (!filename && dfd >= 0) {
-		CLASS(fd, f)(dfd);
+		CLASS(fd_raw, f)(dfd);
 		if (fd_empty(f))
 			return -EBADF;
 		return file_getxattr(fd_file(f), &ctx);
@@ -1027,7 +1027,7 @@ static ssize_t path_listxattrat(int dfd, const char __user *pathname,
 
 	CLASS(filename_maybe_null, filename)(pathname, at_flags);
 	if (!filename && dfd >= 0) {
-		CLASS(fd, f)(dfd);
+		CLASS(fd_raw, f)(dfd);
 		if (fd_empty(f))
 			return -EBADF;
 		return file_listxattr(fd_file(f), list, size);
@@ -1128,7 +1128,7 @@ static int path_removexattrat(int dfd, const char __user *pathname,
 
 	CLASS(filename_maybe_null, filename)(pathname, at_flags);
 	if (!filename && dfd >= 0) {
-		CLASS(fd, f)(dfd);
+		CLASS(fd_raw, f)(dfd);
 		if (fd_empty(f))
 			return -EBADF;
 		return file_removexattr(fd_file(f), &kname);

-- 
2.53.0

