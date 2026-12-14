Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228938;
	b=1n6XnPs+zAActe0MYlJ05AAfJ+629CqAXxGR2VS6H8+0aLn/Jtw1iVJZaHV1GPJicy2s
	 BmgrfRab4QIV/giyBaEwNz9JSsYGLd06thUTxM19NoD8FKH/uKUBR7RYaJhPF3ByyyhPz
	 Iojvo+6u8oj2oYHQW/G1qLFcLuxx6PZ10sc2cXvo5V3KcZ+oNUKYGwbslhn06ZDawEtPg
	 9JyDwn2cXs7T/Lqw4MMd5dh/peH5sjaQWWpglO8DEPZVCHEXkqFtKZYkzhNUNd/rlTFuz
	 S/HP4I5mwAU3zHnUibV8wsW4AlYhLS5ykw4IbvGX8qKf4U7vUAUoqSLQ6lmRDaA4Vog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DTx1DSmB7j/CnOGlmR8bFi25JqwKw7v0SAHUQy8L/34=;
	b=He6YTeQyDoMA0jQS9PgqTiN6Gj8CCOzSZUl+IeAQR6mkAWpufbE+jfXb7t+UGPsys6z8
	 MnpbDUQtpizXHsPOskNQ7A6Rh3yIxXV1BYn7LvhM2LS3ZswlV/ISI+ENZK5EZaXtTSBlU
	 aaLO0WrN4+QrwU14xj3Jh67kJTFyfw10mTC6TAkV9STyF+hboxzYPOCVYwUJsZ60cYDuK
	 enpOeNAq/xFjy+OvSsFHEBno8NLMBDDQe5DxSsqU4+X9u8woFTy+5FP85sS9qp+1cKIVU
	 wLjagKS4X23LIDWHRmXqtjSJOlzJ5E9hnWe7RE31aJgkozCWYpwgxPQxmZ4AS1qbyNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHCOFvRu;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D69D606A32E
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 06:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D69D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHCOFvRu
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38748027e51so1267405eec.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 22:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797228937; x=1797833737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTx1DSmB7j/CnOGlmR8bFi25JqwKw7v0SAHUQy8L/34=;
        b=JHCOFvRu/DpTztgWuJPaxNfL/0wAsKZryEvc/WUecsjt+/gLQLDIAdv6Gx0xy7GBMZ
         uenJVdua5mw4BzdCGk+gIRV+m5A0coxGYGZIyk2saVqVzyujqyQxt2txkFRrcKa7sgK9
         8WVXfn2pczvpg7n1D0gD5yP2YzjE2l2xQV/5/aN2hBKOVtNqgKglE1Lacc9AmkjQlQ+c
         pii/vuKq5ncz462hova+TFcrbkeGhAWIiHHE6HvDHQaOrf/KVUjhCDuCN7BG3s0Z1pDa
         NYekNXaB3JSrVcfnqYYMU19ZtNKlx/OSV13ZaydFQfrHxX/KKdhPHh8ar+nfIjP9v3Mt
         nWTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228937; x=1797833737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTx1DSmB7j/CnOGlmR8bFi25JqwKw7v0SAHUQy8L/34=;
        b=BHw5vZu+bN7iaWlCReWsEluAKcO4YWB5q57KQ805osGyZxVaFO0i1ek9mDErFQ2/TZ
         1Ki01vOKejE53+L5dDXDfVUY9wUOLa1XeXkHXjBAQqZdckNnMMaJLDL70JXUexbLQTSt
         ynlKcQVJb8vgbTOa5WZD5oiB4nOcqGm4jDdcDh1PluZkH+EumJ/Nwlx9RaIbF9l08wFG
         fEeK7/xE86OCc2ZLeudvAtzNNtnr8vZW4M/n0vnd5vYi5bx4m2cmrDR/R6zNnx3kbA3k
         /ecFWrHZkdREF8qqk9AIj+9yqYnwcQy7eWpw4mYQTIQdFAM5oNHrxMIFQYAomi7zQFYI
         F/gw==
X-Forwarded-Encrypted: i=1; AL+hErFCXjZtZhWg7kEw3zgkcy33QvcfQ2N6lXCM4/gqYJXMTjEYOh/YBzXz6udgfUppCEdnh1mEcRU5nHjCedlf@vger.kernel.org
X-Gm-Message-State: AB4q+uEhpLWsByCYkveTYYfc19OqXywGufdmu+zE7LePmH3OaNQ4Q9ZZ
	6mNTg4jKs3gtsk+wqX1HNlhSu3q7nAv+fJn+5TMTY0XjkVHyeCg2H9sq
X-Gm-Gg: AZFdTZd2JWJ5MiXi2HloFNTnLadU9crinZMytUuyRvftM3MpJYlXjwn7Bd72gUxwykz
	42YZU+prfVbbdGIDHuC90arWpajSRIyLwBF3qYE7/fRLER1KUsxUvshqaQWSejYth9HhdUud2+S
	dHAMfQKlaa2Gx9bCS6WQbPXlB0Lq4eHWdFH/LW+2uaihPswO6qMvBktiKbnQ0T47VWfoaqsBeT0
	o2WS7UpP39XKgmgcB0/lLH3+kzZ3BMU9KffcuEC0WwfdY3G6BPB81+hV/L+01eZzMMzXajiCrNw
	GfotbvoRCOYj56l/HoqTJi9Eb4p8xWXo2qqIPQFsvG6LJYJAue4sBAfeFNY8KVUcGv3wlVIGQwk
	4lukRlkx7uCr1hewvrZivvFIK8euQLEfUofkMCO8FrGspOtbO43IPANQdvrtPOeKM7zyATMAMcm
	WBPMshvOLHyyp4fyFB4zN+hB4szmtsKBiEAD5LI0/QkjauCgxudfTQ6kFzswWGl3LBw9eXhORYO
	lXDVwMYCi+lVeDKLoKR69oiQmw40KHItOx545iq3s5nTQPuDuYB0oRdpQDYtTvpCV5al8aCXE+i
	70tdvf7PPgRPm/p4XfUwFUORjpDA4M8tp0De6wnoiCd1/1bWs8pSb0UUHuPIbOl5CmKS/SsShJ5
	ijtRI4ypB05WBSGc9FUYep+SW0Bc0Q+ywZFDRtQ==
X-Received: by 2002:a05:7300:3b1f:b0:358:3426:d601 with SMTP id 5a478bee46e88-389f61e2e97mr7712423eec.2.1797228937480;
        Sun, 13 Dec 2026 22:15:37 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm29174687eec.19.2026.12.13.22.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:15:37 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jann Horn <jannh@google.com>,
	Alexey Dobriyan <adobriyan@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Paul Moore <paul@paul-moore.com>,
	Chen Linxuan <me@black-desk.cn>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	criu@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH v2 2/2] proc: stop the timers file at a privileged execve()
Date: Mon, 14 Dec 2026 06:15:25 +0000
Message-ID: <20261214061525.98810-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214061525.98810-1-dennylin0707@gmail.com>
References: <20261214061525.98810-1-dennylin0707@gmail.com>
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

/proc/<pid>/timers can only be opened by the owner of the task but it
lists the timers the task has at the time of the read. So a file that
was opened before the task executed a set-user-ID program keeps working
afterwards:

  observer, uid 1000              target, uid 1000
  f = open("/proc/<pid>/timers")
                                  execve() of a set-user-ID program
                                  timer_create()
  read(f)
    sigev_value of the new program's timer

That is what the mode of the file is supposed to prevent.

Use the exec id helpers and hold exec_update_lock while the timers are
listed. The file needs its own ->release for that so the exec id can be
freed. Reading a file that was opened before an execve() now fails with
-EACCES if its opener has no access to the new program.

Fixes: 57b8015e07a7 ("posix-timers: Show sigevent info in proc file")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/proc/base.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 91cf64730b15..99bec2a22369 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -2621,16 +2621,25 @@ struct timers_private {
 	struct pid		*pid;
 	struct task_struct	*task;
 	struct pid_namespace	*ns;
+	u64			*exec_id;
 };
 
 static void *timers_start(struct seq_file *m, loff_t *pos)
 {
 	struct timers_private *tp = m->private;
+	int err;
 
 	tp->task = get_pid_task(tp->pid, PIDTYPE_PID);
 	if (!tp->task)
 		return ERR_PTR(-ESRCH);
 
+	err = proc_exec_id_lock(m->file, tp->task, tp->exec_id);
+	if (err) {
+		put_task_struct(tp->task);
+		tp->task = NULL;
+		return ERR_PTR(err);
+	}
+
 	rcu_read_lock();
 	return seq_hlist_start_rcu(&tp->task->signal->posix_timers, *pos);
 }
@@ -2647,9 +2656,10 @@ static void timers_stop(struct seq_file *m, void *v)
 	struct timers_private *tp = m->private;
 
 	if (tp->task) {
+		rcu_read_unlock();
+		proc_exec_id_unlock(tp->task);
 		put_task_struct(tp->task);
 		tp->task = NULL;
-		rcu_read_unlock();
 	}
 }
 
@@ -2695,8 +2705,12 @@ static const struct seq_operations proc_timers_seq_ops = {
 
 static int proc_timers_open(struct inode *inode, struct file *file)
 {
+	u64 *exec_id __free(kfree) = proc_exec_id_open(inode, file);
 	struct timers_private *tp;
 
+	if (IS_ERR(exec_id))
+		return PTR_ERR(exec_id);
+
 	tp = __seq_open_private(file, &proc_timers_seq_ops,
 			sizeof(struct timers_private));
 	if (!tp)
@@ -2704,14 +2718,24 @@ static int proc_timers_open(struct inode *inode, struct file *file)
 
 	tp->pid = proc_pid(inode);
 	tp->ns = proc_pid_ns(inode->i_sb);
+	tp->exec_id = no_free_ptr(exec_id);
 	return 0;
 }
 
+static int proc_timers_release(struct inode *inode, struct file *file)
+{
+	struct seq_file *m = file->private_data;
+	struct timers_private *tp = m->private;
+
+	kfree(tp->exec_id);
+	return seq_release_private(inode, file);
+}
+
 static const struct file_operations proc_timers_operations = {
 	.open		= proc_timers_open,
 	.read		= seq_read,
 	.llseek		= seq_lseek,
-	.release	= seq_release_private,
+	.release	= proc_timers_release,
 };
 #endif
 
-- 
2.43.0

