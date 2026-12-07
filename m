Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679236;
	b=AXmMi9Br1Y+I7CwQjuSE+cN6aG9akNN9q2DBCPRja3xtN/n6kj8jCus8dzbnQtfAi39j
	 wZKaMEiE8fGc5yoYxl88KryLH+z3cerrz56BrLL1W00+HsYUZzpSh9eV/KM0xOHVk89ob
	 wdVzsVgMgv6WCFkkflCReO99Xaw9PUtcYzCemXG7y2rRVucyuBn2Tzi7mD4GE3318v3+O
	 0CL1suJq3dVnmvxG8ykgMaqMSFoZxl2PO8qNtK60o6dWjuQDJ+HkzqiwPytRQzSrNsxyY
	 Ynfx4hEpzth8hf8TGogF9ZZPHaiwlzZR87YtKcriir4EKflq1JdAE2XCRAs6qsi+07Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NNeTDAGW4jxYr7j71SvOFdnz3gbbNKRE4Keejx0nK84=;
	b=meCScy5itUJkeriKFRSTjXvUkDwNBjdFTcN0IVVh5KqZ+/0FJ98schFxEMnTwHc3p9C5
	 558lTBAfGIT//9WeDx3AOoebE1gzsBu1jlhDxRhK/WIvHoPrJiZYAxvqH72mJST1RvEwd
	 HklGn/VSRzjBbwhyyQEo3Slhx0OCd99hi/jICcNJ4eNVHZUdKiLqw5hFt3SzzrIkmrFGw
	 5vLJDKeBfcRSMS+uAOc7zP5kj3c6KU6wILkqMNvn7pqjUODpxkDq3n99/mWXYSX8Edd0u
	 WRtCQUiCFjxvaseBapla4YOJ787Qo04JsGIYytB3fccuLDAKNVeqm9zXx+eWGWMRa6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GIQYnskM;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43803606A330
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 21:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43803606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GIQYnskM
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so4348606eec.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 13:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679235; x=1797284035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNeTDAGW4jxYr7j71SvOFdnz3gbbNKRE4Keejx0nK84=;
        b=GIQYnskM1cCuGTvnRbLXQAIgqAGCO6IKUaRlmMDObsYIUajXXRbtzuVcQf7R4ZpaRw
         F3qxQ/80d2Z9vtcFyYRj3eTb0AH3rqfBPFO/w4t+GaZdbkCxRDRoq9fNofU9T5HPFlOa
         0iph4EtGd5Ynv/dOjKx6gz8hRwNkSv3Vqm67Jf0QjConVDOWykNxgbOsniN3lbF3cHgD
         DqKrWB1BxRQbaBwKIOMeju4pgIS7Lw+SnhZMkWkKqdZ7dU5rmvpPn92bUhg0Q6knhxIE
         NYUzu3mrUR5Is2Ol0DPcDiOPGqdmdOFmKU6RFA5Ae6rLy2sob8DpivvxE25YYMY4u2/A
         1rsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679235; x=1797284035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNeTDAGW4jxYr7j71SvOFdnz3gbbNKRE4Keejx0nK84=;
        b=BnsQh1+ZhRc9fwKGf0qvsv+UwnFCRGkCxCiA9HiitIxio1h/qo610PSiH9wtoft5pO
         0tiHWwcZiXqUlEikofSyutvJoC+qPc+E0OnVT7WbLFBWu2PoVxS7P64owvaU5ZAejeLl
         0emHKwwUtNWecPsGKIWjNpzCjDfz874DbbjdFCBa55jqHKQjs0NAuSKzo0269qariXTe
         TifX3UEqzv57fdjI5YZ0lU+5fsXP+7PX6u2U13Vs3GY/qsYd8BMFwhEIBai/NN8vB6VI
         LazaNGpiVjjhaXAAbA8vsFPeZCKTXY8G699iZCCnCgzn4D8/+t0ipOOnH4mFx8p5y+NY
         beHg==
X-Forwarded-Encrypted: i=1; AL+hErHG/fbctWTeUTvZUXrd4N/EgGqc87ecoFbz8jvBmNOhvwhr24FxRqLrwHItnc//81rxQGMUP+qFCXqmckna@vger.kernel.org
X-Gm-Message-State: AB4q+uF+HWZ/3wsQ2L+/TLzRpcMRmr8AbkC24gTEIlV3h6ol+j4Wu4el
	s4gMuuxNckP0ybL+FlqcoHXaKogavoE6A51wbKCGDOHWCYoxlLIgO3L2FI2EslLzJA4=
X-Gm-Gg: AZFdTZcHOljnF+jMPggeA+kAbGfuLQoWIdlP7aSLhgby/ZX88ojRgOlRc/Z+WYKuufW
	4bOwag+dzz7epqd2g1rPm2sbrYllZedUOJv9RG0NghIzn/xCHwFeSJmG3nV1DLW7Ywkc/XFnGoO
	4Az+A15NvT4QVrL5sh8ynTKp445TIFxjFAw9qI7Gbkvm5evZncRdJAs3GPQc6uz3xjW+U56UB4v
	5xySIcEJ24ycMQzKx8uxO+dhsYxQ4/HoRyf0XWPt17QFc6m/u3jsMtajQohx6wXDefAR9jmDCZv
	KlcF0hs2hlAgj04bkR9vf/Jy+G4HzfmQbJ6pwaSlDZ/LBQ41jFMDIB1VfZhfyV/ugFavnAJW7X/
	tDLoAADNHdY4LGa4RWGo8xl4heZFiHu/xRYjhTQnZDAChlutrfJdwKi1XV7nGuhlkXZFOvcJRoM
	BmFw5xhTvtafPOmy3cTZtb0Y5n9DDt046PEcIKo3N/KpHIBmrDx5UP/ANKzYdhzw1Soxg4BXycp
	zYAa0UuUYPgqktrkLnAXVeQ0jrQ+YF0Eq7Vo6oU66ArJlOwOKeALph98PaskqFonIZNiflnS28O
	lQea06M2Vfe2k0rbLRukUmDYCJusTD5rKG4Ms/IZ4+HbDlx1xO1zbclXe3Orxhzd2LsOEShUOk8
	OcuYBaocE7cE14PQoqGaDJB/ZKzlf6qL3iNgA0sVrRJu8OQKx
X-Received: by 2002:a05:693c:864e:10b0:386:ebc5:4747 with SMTP id 5a478bee46e88-387520dbf49mr13870372eec.11.1796679235402;
        Mon, 07 Dec 2026 13:33:55 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm47469710eec.23.2026.12.07.13.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:54 -0700
Subject: [PATCH 1/2] inotify: convert read to read_iter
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
Message-Id: <20261207-nowait-fsnotify-v1-1-9dfc0957f143@kernel.dk>
References: <20261207-nowait-fsnotify-v1-0-9dfc0957f143@kernel.dk>
In-Reply-To: <20261207-nowait-fsnotify-v1-0-9dfc0957f143@kernel.dk>
To: Jan Kara <jack@suse.cz>, Amir Goldstein <amir73il@gmail.com>, 
 Matt Bobrowski <matt@bobrowski.net>, Christian Brauner <brauner@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-fsdevel@vger.kernel.org
X-Mailer: b4 0.15.2

inotify reads go through ->read, which can't be told about IOCB_NOWAIT,
so io_uring has to hand every read of a blocking inotify fd to io-wq.
Convert it to read_iter, treat IOCB_NOWAIT like O_NONBLOCK, and create
the file with FMODE_NOWAIT.

Cc: Jan Kara <jack@suse.cz>
Cc: Amir Goldstein <amir73il@gmail.com>
Cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 fs/notify/inotify/inotify_user.c | 49 ++++++++++++++++++++--------------------
 1 file changed, 24 insertions(+), 25 deletions(-)

diff --git a/fs/notify/inotify/inotify_user.c b/fs/notify/inotify/inotify_user.c
index 5f19c24ec187..a0ebb3ec15e1 100644
--- a/fs/notify/inotify/inotify_user.c
+++ b/fs/notify/inotify/inotify_user.c
@@ -28,6 +28,7 @@
 #include <linux/anon_inodes.h>
 #include <linux/uaccess.h>
 #include <linux/poll.h>
+#include <linux/uio.h>
 #include <linux/wait.h>
 #include <linux/memcontrol.h>
 #include <linux/security.h>
@@ -198,7 +199,7 @@ static struct fsnotify_event *get_one_event(struct fsnotify_group *group,
  */
 static ssize_t copy_event_to_user(struct fsnotify_group *group,
 				  struct fsnotify_event *fsn_event,
-				  char __user *buf)
+				  struct iov_iter *to)
 {
 	struct inotify_event inotify_event;
 	struct inotify_event_info *event;
@@ -221,11 +222,9 @@ static ssize_t copy_event_to_user(struct fsnotify_group *group,
 	inotify_event.cookie = event->sync_cookie;
 
 	/* send the main event */
-	if (copy_to_user(buf, &inotify_event, event_size))
+	if (copy_to_iter(&inotify_event, event_size, to) != event_size)
 		return -EFAULT;
 
-	buf += event_size;
-
 	/*
 	 * fsnotify only stores the pathname, so here we have to send the pathname
 	 * and then pad that pathname out to a multiple of sizeof(inotify_event)
@@ -233,12 +232,12 @@ static ssize_t copy_event_to_user(struct fsnotify_group *group,
 	 */
 	if (pad_name_len) {
 		/* copy the path name */
-		if (copy_to_user(buf, event->name, name_len))
+		if (copy_to_iter(event->name, name_len, to) != name_len)
 			return -EFAULT;
-		buf += name_len;
 
 		/* fill userspace with 0's */
-		if (clear_user(buf, pad_name_len - name_len))
+		if (iov_iter_zero(pad_name_len - name_len, to) !=
+		    pad_name_len - name_len)
 			return -EFAULT;
 		event_size += pad_name_len;
 	}
@@ -246,22 +245,21 @@ static ssize_t copy_event_to_user(struct fsnotify_group *group,
 	return event_size;
 }
 
-static ssize_t inotify_read(struct file *file, char __user *buf,
-			    size_t count, loff_t *pos)
+static ssize_t inotify_read(struct kiocb *iocb, struct iov_iter *to)
 {
+	struct file *file = iocb->ki_filp;
 	struct fsnotify_group *group;
 	struct fsnotify_event *kevent;
-	char __user *start;
+	size_t done = 0;
 	int ret;
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 
-	start = buf;
 	group = file->private_data;
 
 	add_wait_queue(&group->notification_waitq, &wait);
 	while (1) {
 		spin_lock(&group->notification_lock);
-		kevent = get_one_event(group, count);
+		kevent = get_one_event(group, iov_iter_count(to));
 		spin_unlock(&group->notification_lock);
 
 		pr_debug("%s: group=%p kevent=%p\n", __func__, group, kevent);
@@ -270,31 +268,30 @@ static ssize_t inotify_read(struct file *file, char __user *buf,
 			ret = PTR_ERR(kevent);
 			if (IS_ERR(kevent))
 				break;
-			ret = copy_event_to_user(group, kevent, buf);
+			ret = copy_event_to_user(group, kevent, to);
 			fsnotify_destroy_event(group, kevent);
 			if (ret < 0)
 				break;
-			buf += ret;
-			count -= ret;
+			done += ret;
 			continue;
 		}
 
 		ret = -EAGAIN;
-		if (file->f_flags & O_NONBLOCK)
+		if (file->f_flags & O_NONBLOCK || iocb->ki_flags & IOCB_NOWAIT)
 			break;
 		ret = -ERESTARTSYS;
 		if (signal_pending(current))
 			break;
 
-		if (start != buf)
+		if (done)
 			break;
 
 		wait_woken(&wait, TASK_INTERRUPTIBLE, MAX_SCHEDULE_TIMEOUT);
 	}
 	remove_wait_queue(&group->notification_waitq, &wait);
 
-	if (start != buf && ret != -EFAULT)
-		ret = buf - start;
+	if (done && ret != -EFAULT)
+		ret = done;
 	return ret;
 }
 
@@ -357,7 +354,7 @@ static long inotify_ioctl(struct file *file, unsigned int cmd,
 static const struct file_operations inotify_fops = {
 	.show_fdinfo	= inotify_show_fdinfo,
 	.poll		= inotify_poll,
-	.read		= inotify_read,
+	.read_iter	= inotify_read,
 	.fasync		= fsnotify_fasync,
 	.release	= inotify_release,
 	.unlocked_ioctl	= inotify_ioctl,
@@ -682,7 +679,6 @@ static struct fsnotify_group *inotify_new_group(unsigned int max_events)
 static int do_inotify_init(int flags)
 {
 	struct fsnotify_group *group;
-	int ret;
 
 	/* Check the IN_* constants for consistency.  */
 	BUILD_BUG_ON(IN_CLOEXEC != O_CLOEXEC);
@@ -696,12 +692,15 @@ static int do_inotify_init(int flags)
 	if (IS_ERR(group))
 		return PTR_ERR(group);
 
-	ret = anon_inode_getfd("inotify", &inotify_fops, group,
-				  O_RDONLY | flags);
-	if (ret < 0)
+	FD_PREPARE(fdf, O_RDONLY | flags,
+		   anon_inode_getfile_fmode("inotify", &inotify_fops, group,
+					    O_RDONLY | flags, FMODE_NOWAIT));
+	if (fdf->fd < 0) {
 		fsnotify_destroy_group(group);
+		return fdf->fd;
+	}
 
-	return ret;
+	return fd_publish(fdf);
 }
 
 SYSCALL_DEFINE1(inotify_init1, int, flags)

-- 
2.55.0

