Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797923259;
	b=3hwFhhryXpGFACkHhrVZ+xaCgBskPfOATTlIs93YGPF0+nYNaSXviAvw1bC0VEj6foR+
	 7a3k0jp20EHFu1qw8NpI3KDL8cYIXHLb6Ng7lpg4Cca0ZvQdT+sYrvOJcfWY0oBOWV0eb
	 UH/YMZU1KdGkMxwLOtNI+F5ErGSvCwcK4UOGyH6itQnCcPhsNmwcv4NC2Liv0Es1a8gdj
	 OTAhcSu5yJcuouRn9CoAurMEJB6BU60uSEor9pGwAHjsH4n+YoasfFqDw9ZshMyCkNKsl
	 hriK5Ng2NyllzRch48Yiru40SCEutXKeirlxIYYla5WUM6Yl4Aq7HuHKtWknD0+yNkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7VCgnSIvc5lz/OtBwAWjnFsF0mxH96h7uOtEwwOneoM=;
	b=5PJeao5tSJ0kgVF5EiyES3FEr+fq8CTsGSkif52ugeDMJwa5nZrFr3cznirbNfUFtMCL
	 f91KQNmWAHC7aQksKVqHisFwtPtb+xat+QMZmZKuESbtnN4m+/CNOTxZdanxyfT1aRmhy
	 Ep6cUM0P04+CR6Oza1SsJ5v7R5N9NrtsXoku2jnNaAoAxXQOnQivGRXpTqyK2unWnRvYc
	 QoAOjuFvha3SRkQ1ZV7I8ncF/WlPYnCbv7HmrPIgZBfts3e2jNCQK2uugDPIHIeSXmWXO
	 O6YvaOsS7HrufF7FknpNSm4ssOe8tQ51PCjpnonrYYckdMBOzThkAIVp8hVSqOyzMlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6NXGxTb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B35C606A33D
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 07:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B35C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6NXGxTb
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b90470a69dso1003897b3.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 23:07:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797923256; cv=none;
        d=google.com; s=arc-20260327;
        b=pItmJ8I60JQjTJnvSPPR554mLmmBe0tWj3jJ6J6NsPonqV7NzA2Ua2ldXsvaX0lEfg
         Xnd6v6KOwOg1eZNjlxZgCkTuUwf8FDBxu/sJO/Z9w0ujaRMKWKcXGOSRhLf70qowstnK
         alMW3ThTZaJIcGLDzqQQXdsp86fZIx3PToQsrdeJc5WLahrfqBVRvelPlB6eEGpuyKjV
         DhRLGuWcWNNneSBJhn2NvxCKeWIndyBMInBSDQn5V8es8Qrkf3TddT056k0JNO69avC9
         ov6J/t7pegK3w+UhEMQgnQAIn/gBQnBZAEuh9gM/pObXgU3Zq6XmZx341sOd4sKVbGxj
         HjFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7VCgnSIvc5lz/OtBwAWjnFsF0mxH96h7uOtEwwOneoM=;
        fh=4bvBElgQ18KciVu85AdvZ+7pyBZe+cTnsmeJNOq36wM=;
        b=AsvYv8kIlNy+YaCdLh3eMaogqnpBtHXmyzmTzu6r8MtYWPyqWkcyGa1JloqbBZxpRi
         PFe7sKmso4MZQfCpTYXcfKq4T4knU5ADHKmvtKVCzF0tkqkHogUe/L0YXaw9hen8eiLl
         V2cJLSvNKnXtKx2g1qfXmeo+cdAL9CQP78xoC3dyHpyR7CjfxwfYtRgSp84K8k51ooEC
         89JSurs3UaktXcfNDvwBwiJuE1RpbA4C2YZOY/26yEKgf73JaZE8z5ddc/JUEpmfVxSB
         pMTUUE0byj82jGWkvG+Z+hRA8Ux+WubqPU/0RmMtdHK8HZDbyqJi0bUcPR1c0uCZCdgP
         xauw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923256; x=1798528056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7VCgnSIvc5lz/OtBwAWjnFsF0mxH96h7uOtEwwOneoM=;
        b=p6NXGxTbZjz7WE+yGdi0nHyQCLG4DeZ8x8wtScuhclwbuZvwbpoV80U7UZUmDFzMtw
         KESw1/nO1fRhxSIjlcKsR+Ss34Wnbb10Dv0hzUeuJffBUw/Fy861NqBgACXP+uNSVdmV
         6MSJjL1c5o4Kf3hc7iCi3jdEnKE59serUva6WvAUetH1KCSBtoGGhJ6TdKnqpN5ySENV
         5WehqsRcT6G+jcKaKYCUc+du87Xld0duxA8P05aNM0TpXYI7pjUL3NWcLKx79n8iQxhT
         3QG5LD4VVAIlLcbqIoJsnREliVE6BRgL1+r4v7cXJ3nZkDx+MMYipVuiPOgptOMgLS2h
         PxVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923256; x=1798528056;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7VCgnSIvc5lz/OtBwAWjnFsF0mxH96h7uOtEwwOneoM=;
        b=Lpgz5sCBBYtEDaKeBgEVhl48sLf3JKaT3bFbjpsx69eQ4NYTHevemyNr+PcuXGYpA9
         ganCLnYr0bD9upgCj7rdKUIKl972JeGc+q/iTuaK3x/J9wkg+n7hoxidhr7zv0l4ZiaF
         D6LqFBA4pEZd9DO9dJLtQ0jisMfmzviFBO5LsF8yANx5Aq7NCKo/cAc+9/m4dY9WR9F4
         VTd1yNKfyqhlv49+r1DotGzc7/mig2DywfhVPXiBi6BYaydNkxeyZxoZgW9c6XbDIhu1
         2GDsFnTnsg3OYtQl/uTIM2GetP6omGZjt+7yoUlCRC3gWcW6JUesfapYyru3/wweCbMw
         nq0g==
X-Forwarded-Encrypted: i=1; AL+hErFLlnlxhRsUvhrs0vYjzmufrJzetwsdiUZYh1c3LlRGB8uKbkMZSaHIk+Dc+Z9HuCYPPeu31ZzcQuVlzrbD@vger.kernel.org
X-Gm-Message-State: AB4q+uHBxVAvIq1XdrmXQbeAtTNAf6aT8oceC3/UKaRspkZoyXipN9WM
	DwJQw5HItyV7yxv48uy28Ms02fY0uymbrDL6QKSpf3fwDG1oOOUc08q92jqXM+V7HosZAGtWN+e
	w/RxjGxxP9Yd7SJbtJnyqk6zH3q+Lhhw=
X-Gm-Gg: AZFdTZcobNmm19nUm44CgYb8NoWHnet7QOL2XkL5RQyAiIPNGQGE1XxA7Y0tdR+Rsvb
	EyxU85CoDFVgaHR3PcGzBjE/fsigGAJMShz9EoWMlfsRFSVo0TzUmlrlLsOQZANKlReJC5gG4TM
	XJ7ZftJ6s41EV5pqShob3RnD3i9+Oh57zU5bVhDTqp4YTmLOtKJbVgMsSqMiw8p/qLcJU9s8HRR
	Di2J5I6G+cKcuvxOA9gvwB5kqpPJ6M8itVBG3IiGJdEd+PJFdtP1mzEaZPW7+Zqi0VsPLPBc2uM
	WJYHoXUa1yiz+Cl0FOlbYmi+EWgEr367/0HqG2hmqAYPWp/Hr7GPJ8Zv3sZ4U5PjFnndSVQcruJ
	M7Ze5oFkdGX2tPmBH5wAru/fHUhig+Ablr3XFd27gJDJIx6J/X/oBLwvBz72n
X-Received: by 2002:a05:690c:a65c:b0:8b5:3578:f44a with SMTP id
 00721157ae682-8b91920a95bmr2469187b3.37.1797923256328; Mon, 21 Dec 2026
 23:07:36 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044318.3905191-1-l1za0.sec@gmail.com> <20261219061005.GC989762@ZenIV>
 <20261219102809.1340911-1-l1za0.sec@gmail.com> <CAAwbnpdhhv4yr74P6QoK1qFj4mabe8T3EPRof9Rp1N08GyUDNg@mail.gmail.com>
In-Reply-To: <CAAwbnpdhhv4yr74P6QoK1qFj4mabe8T3EPRof9Rp1N08GyUDNg@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Tue, 22 Dec 2026 15:07:25 +0800
X-Gm-Features: Aa3M54rfvWVRVm3etmS5nOoGE1KBVKc7G1Ot5ZpAM-KV_x8hilCj3vXkFOlYeBk
Message-ID: <CAAwbnpfgpM1rVRJtNCrmBfWGN2DZEN1EB7w3MAy_YEwqbq3Q1Q@mail.gmail.com>
Subject: Re: [PATCH v2] fs: defer filesystem inode freeing after
 initialization failure
To: viro@zeniv.linux.org.uk
Cc: brauner@kernel.org, jack@suse.cz, rostedt@goodmis.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 3:30=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 6:28=E2=80=AFPM Haocheng Yu <l1za0.sec@gmail.com>=
 wrote:
> >
> > A filesystem alloc_inode callback can publish its inode on an RCU
> > protected list before inode_init_always() succeeds. For example, tracef=
s
> > adds the inode to tracefs_inodes, which remount traverses under RCU.
> >
> > If inode_init_always() fails, alloc_inode() calls the filesystem's
> > destroy_inode callback to unlink the inode, but then invokes i_callback=
()
> > synchronously. The free_inode callback can therefore free the object
> > while an RCU reader still holds it.
> >
> > Use call_rcu() unconditionally at the tail of this failure path, just a=
s
> > destroy_inode() does. This also defers generic inode freeing, avoiding =
a
> > special case on an already slow error path. Filesystems that handle
> > freeing in destroy_inode without a free_inode callback still return ear=
ly.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing =
freeing")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > ---
> > v2:
> > - Use call_rcu() without testing ops->free_inode, as suggested by Al Vi=
ro.
> >   Keep the failure cleanup consistent with the tail of destroy_inode().
> >
> >  fs/inode.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/fs/inode.c b/fs/inode.c
> > --- a/fs/inode.c
> > +++ b/fs/inode.c
> > @@ -349,7 +349,7 @@
> >                                 return NULL;
> >                 }
> >                 inode->free_inode =3D ops->free_inode;
> > -               i_callback(&inode->i_rcu);
> > +               call_rcu(&inode->i_rcu, i_callback);
> >                 return NULL;
> >         }
> >
> >
> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > --
> > 2.43.0
>
> Please hold off on applying this patch for now. I need to properly reprod=
uce
> and verify the issue before resending it.
>
> Sorry for the inconvenience.

Testing:
Validated on Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU
TCG x86_64 guest with KASAN, FAILSLAB, KPROBES, PREEMPT and the
required debugging
options enabled.

The test uses failslab, restricted to lsm_inode_cache allocations in a
thread creating tracefs instance
directories, to make security_inode_alloc() fail with -ENOMEM after
the inode has been published to
tracefs_inodes. Concurrently, another thread repeatedly remounts
tracefs with uid=3D/gid=3D options,
traversing the list under RCU.

To reliably expose the race, a test-only kprobe delays the reader by 2
ms when it encounters an in-flight
inode (i_ino =3D=3D 0). This only affects timing and does not modify
kernel or list state. The probe also
records whether the race window was reached.

Across ten fresh QEMU boots without the patch, every boot triggered a
KASAN slab-use-after-free in
tracefs_apply_options(). With the patch applied, twenty fresh boots
produced no KASAN reports.
The probe still observed in-flight inodes in every boot, and
tracefs_destroy_inode() was still called on
the failure path, confirming that the same execution path was
exercised. The fix defers freeing through
call_rcu(), keeping the inode alive until the RCU read-side critical
section completes.


=3D=3D=3D=3D=3D init.c =3D=3D=3D=3D=3D

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <sched.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/klog.h>
#include <sys/mount.h>
#include <sys/prctl.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>

#ifndef ALLOC_THREADS
#define ALLOC_THREADS 1
#endif
#ifndef READER_THREADS
#define READER_THREADS 1
#endif
#ifndef ITER_PER_THREAD
#define ITER_PER_THREAD 150
#endif
#ifndef ALLOC_CPU
#define ALLOC_CPU 0
#endif
#ifndef READER_CPU
#define READER_CPU 1
#endif
static atomic_int stop_flag;
static atomic_long alloc_attempts;
static atomic_long alloc_einval;
static atomic_long alloc_enomem;
static atomic_long alloc_success;
static atomic_long alloc_other;
static atomic_long remount_attempts;
static atomic_long remount_ok;
static atomic_long remount_fail;
static atomic_int alloc_done;
static atomic_int reader_done;

struct thread_arg {
long id;
int cpu;
};

static long long now_ms(void);

static void say(const char *format, ...)
{
char buffer[4096];
va_list args;
int length;

va_start(args, format);
length =3D vsnprintf(buffer, sizeof(buffer), format, args);
va_end(args);
if (length <=3D 0)
return;
if ((size_t)length >=3D sizeof(buffer))
length =3D (int)sizeof(buffer) - 1;
(void)write(STDOUT_FILENO, buffer, (size_t)length);
}

static int write_text(const char *path, const char *text)
{
int fd =3D open(path, O_WRONLY | O_CLOEXEC);
ssize_t length =3D (ssize_t)strlen(text);
int saved;

if (fd < 0) {
say("WRITE_OPEN_FAILED path=3D%s errno=3D%d\n", path, errno);
return -1;
}
errno =3D 0;
if (write(fd, text, (size_t)length) !=3D length) {
saved =3D errno;
say("WRITE_FAILED path=3D%s errno=3D%d\n", path, saved);
close(fd);
return -1;
}
close(fd);
return 0;
}

static char *read_file(const char *path, size_t limit, size_t *length_out)
{
size_t capacity =3D 4096, used =3D 0;
char *buffer =3D malloc(capacity + 1);
int fd;

if (!buffer)
return NULL;
fd =3D open(path, O_RDONLY | O_CLOEXEC);
if (fd < 0) {
say("READ_OPEN_FAILED path=3D%s errno=3D%d\n", path, errno);
free(buffer);
return NULL;
}
for (;;) {
ssize_t got;

if (used =3D=3D capacity) {
char *grown;

if (capacity >=3D limit)
break;
if (capacity * 2 > limit)
capacity =3D limit;
else
capacity *=3D 2;
grown =3D realloc(buffer, capacity + 1);
if (!grown) {
free(buffer);
close(fd);
return NULL;
}
buffer =3D grown;
}
got =3D read(fd, buffer + used, capacity - used);
if (got < 0) {
if (errno =3D=3D EINTR)
continue;
say("READ_FAILED path=3D%s errno=3D%d\n", path, errno);
break;
}
if (got =3D=3D 0)
break;
used +=3D (size_t)got;
}
close(fd);
buffer[used] =3D '\0';
if (length_out)
*length_out =3D used;
return buffer;
}

static int count_substring(const char *haystack, const char *needle)
{
int count =3D 0;
size_t needle_length =3D strlen(needle);

if (!needle_length)
return 0;
while ((haystack =3D strstr(haystack, needle)) !=3D NULL) {
count++;
haystack +=3D needle_length;
}
return count;
}

static void mount_one(const char *source, const char *target, const char *t=
ype)
{
int rc;

(void)mkdir(target, 0755);
errno =3D 0;
rc =3D mount(source, target, type, 0, NULL);
say("MOUNT type=3D%s target=3D%s rc=3D%d errno=3D%d\n", type, target, rc,
   rc < 0 ? errno : 0);
}

static int load_module_file(const char *path)
{
int fd =3D open(path, O_RDONLY | O_CLOEXEC);
int rc, saved;

if (fd < 0) {
say("PROBE_MODULE_OPEN_FAILED errno=3D%d\n", errno);
return -1;
}
errno =3D 0;
rc =3D (int)syscall(SYS_finit_module, fd, "", 0);
saved =3D errno;
close(fd);
say("PROBE_MODULE_LOAD rc=3D%d errno=3D%d\n", rc,
   rc < 0 ? saved : 0);
return rc;
}

static unsigned long read_ulong_file(const char *path)
{
char *text =3D read_file(path, 4096, NULL);
unsigned long value =3D 0;

if (text) {
value =3D strtoul(text, NULL, 10);
free(text);
}
return value;
}

static int set_make_it_fail(void)
{
const char *path =3D "/proc/thread-self/make-it-fail";
int fd =3D open(path, O_WRONLY | O_CLOEXEC);

if (fd < 0)
return -errno;
if (write(fd, "1", 1) !=3D 1) {
int saved =3D errno;

close(fd);
return -saved;
}
close(fd);
return 0;
}

static void pin_cpu(int cpu)
{
cpu_set_t set;

CPU_ZERO(&set);
CPU_SET(cpu, &set);
if (sched_setaffinity(0, sizeof(set), &set) !=3D 0)
say("AFFINITY_FAILED cpu=3D%d errno=3D%d\n", cpu, errno);
}

static void *alloc_thread(void *arg)
{
struct thread_arg *t =3D arg;
char path[128];
long i;
int fail_rc;

(void)prctl(PR_SET_NAME, "inode-alloc");
pin_cpu(t->cpu);
fail_rc =3D set_make_it_fail();
if (fail_rc !=3D 0)
say("ALLOC_SET_MKFAIL_FAILED thread=3D%ld rc=3D%d\n", t->id,
   fail_rc);
for (i =3D 0; i < ITER_PER_THREAD; i++) {
int rc, err;

if (atomic_load_explicit(&stop_flag, memory_order_relaxed))
break;
snprintf(path, sizeof(path), "/t/instances/x%ld_%ld", t->id, i);
errno =3D 0;
rc =3D mkdir(path, 0755);
err =3D errno;
if (rc =3D=3D 0) {
atomic_fetch_add_explicit(&alloc_success, 1,
 memory_order_relaxed);
(void)rmdir(path);
} else if (err =3D=3D EINVAL) {
atomic_fetch_add_explicit(&alloc_einval, 1,
 memory_order_relaxed);
} else if (err =3D=3D ENOMEM) {
atomic_fetch_add_explicit(&alloc_enomem, 1,
 memory_order_relaxed);
} else {
long n =3D atomic_fetch_add_explicit(&alloc_other, 1,
  memory_order_relaxed);
if (n < 5)
say("ALLOC_UNEXPECTED thread=3D%ld i=3D%ld errno=3D%d\n",
   t->id, i, err);
}
atomic_fetch_add_explicit(&alloc_attempts, 1,
 memory_order_relaxed);
}
atomic_fetch_add_explicit(&alloc_done, 1, memory_order_relaxed);
return NULL;
}

static void *reader_thread(void *arg)
{
struct thread_arg *t =3D arg;

(void)prctl(PR_SET_NAME, "inode-reader");
pin_cpu(t->cpu);

while (!atomic_load_explicit(&stop_flag, memory_order_relaxed)) {
int rc;

errno =3D 0;
rc =3D mount(NULL, "/t", NULL, MS_REMOUNT, "uid=3D1000,gid=3D1000");
if (rc =3D=3D 0)
atomic_fetch_add_explicit(&remount_ok, 1,
 memory_order_relaxed);
else
atomic_fetch_add_explicit(&remount_fail, 1,
 memory_order_relaxed);
atomic_fetch_add_explicit(&remount_attempts, 1,
 memory_order_relaxed);
}
atomic_fetch_add_explicit(&reader_done, 1, memory_order_relaxed);
return NULL;
}

static long long now_ms(void)
{
struct timespec ts;

clock_gettime(CLOCK_MONOTONIC, &ts);
return (long long)ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
}

int main(void)
{
pthread_t alloc_t[ALLOC_THREADS], reader_t[READER_THREADS];
struct thread_arg alloc_a[ALLOC_THREADS], reader_a[READER_THREADS];
char *log;
char *trace =3D NULL;
size_t trace_len =3D 0;
long long start_ms, first_start_ms, wait_elapsed_ms =3D 0;
int i, kasan_seen =3D 0;
long trace_in =3D 0, trace_written =3D 0;

say("INODE_TEST_BEGIN\n");
mount_one("proc", "/proc", "proc");
mount_one("sysfs", "/sys", "sysfs");
mount_one("debugfs", "/debug", "debugfs");
mount_one("tracefs", "/t", "tracefs");

        /* Only the lsm_inode_cache allocations of marked threads fail. */
if (write_text("/debug/failslab/cache-filter", "1\n") ||
   write_text("/debug/failslab/ignore-gfp-wait", "0\n") ||
   write_text("/debug/failslab/task-filter", "1\n") ||
   write_text("/debug/failslab/probability", "100\n") ||
   write_text("/debug/failslab/interval", "1\n") ||
   write_text("/debug/failslab/times", "-1\n") ||
   write_text("/debug/failslab/verbose", "0\n") ||
   write_text("/sys/kernel/slab/lsm_inode_cache/failslab", "1\n")) {
say("SETUP_FAILED fault-injection configuration\n");
goto out;
}

/* Record calls to the tracefs destroy_inode callback from alloc_inode. */
write_text("/t/tracing_on", "0\n");
write_text("/t/current_tracer", "nop\n");
if (write_text("/t/set_ftrace_filter", "tracefs_alloc_inode\n") ||
   write_text("/t/set_ftrace_filter", "tracefs_destroy_inode\n") ||
   write_text("/t/current_tracer", "function\n") ||
   write_text("/t/tracing_on", "1\n")) {
say("SETUP_FAILED ftrace configuration\n");
goto out;
}

if (load_module_file("/inode_window_probe.ko") !=3D 0) {
say("SETUP_FAILED window probe module\n");
goto out;
}

for (i =3D 0; i < READER_THREADS; i++) {
reader_a[i].id =3D i;
reader_a[i].cpu =3D READER_CPU;
if (pthread_create(&reader_t[i], NULL, reader_thread,
  &reader_a[i]) !=3D 0) {
say("PTHREAD_CREATE_FAILED reader %d\n", i);
goto out;
}
}
/* Make sure the RCU-facing remount reader has entered its loop. */
for (i =3D 0; i < 10000; i++) {
if (atomic_load(&remount_attempts) > 0)
break;
usleep(100);
}
say("READER_STARTED attempts=3D%ld\n", atomic_load(&remount_attempts));

start_ms =3D now_ms();
for (i =3D 0; i < ALLOC_THREADS; i++) {
alloc_a[i].id =3D i;
alloc_a[i].cpu =3D ALLOC_CPU;
if (pthread_create(&alloc_t[i], NULL, alloc_thread,
  &alloc_a[i]) !=3D 0) {
say("PTHREAD_CREATE_FAILED allocator %d\n", i);
goto out;
}
}
first_start_ms =3D now_ms();
say("ALLOC_THREADS_SPAWNED=3D%d\n", ALLOC_THREADS);

log =3D malloc(2 * 1024 * 1024 + 1);
if (!log) {
say("KLOG_MALLOC_FAILED\n");
goto out;
}
while (atomic_load(&alloc_done) < ALLOC_THREADS) {
int n;

usleep(2000);
n =3D klogctl(3, log, 2 * 1024 * 1024);
if (n > 0) {
log[n] =3D '\0';
if (strstr(log, "BUG: KASAN") ||
   strstr(log, "slab-use-after-free")) {
kasan_seen =3D 1;
break;
}
}
if (now_ms() - first_start_ms > 60000) {
say("WALL_LIMIT_REACHED\n");
break;
}
}
{
long long waited_ms =3D now_ms() - first_start_ms;

atomic_store(&stop_flag, 1);
for (i =3D 0; i < 5000; i++) {
if (atomic_load(&reader_done) >=3D READER_THREADS &&
   atomic_load(&alloc_done) >=3D ALLOC_THREADS)
break;
usleep(1000);
}
wait_elapsed_ms =3D waited_ms;
}
/* Let the threaded printk console drain the KASAN report before
* this thread writes its machine-readable summary to ttyS0. */
sleep(3);

trace =3D read_file("/t/trace", 8U * 1024U * 1024U, &trace_len);
if (trace) {
char *header =3D strstr(trace, "entries-in-buffer/entries-written:");

if (header)
(void)sscanf(header,
    "entries-in-buffer/entries-written: %ld/%ld",
    &trace_in, &trace_written);
say("TRACE_BYTES=3D%zu\n", trace_len);
say("TRACE_ENTRIES_IN_BUFFER=3D%ld\n", trace_in);
say("TRACE_ENTRIES_WRITTEN=3D%ld\n", trace_written);
say("TRACE_HAS_ALLOC_INODE=3D%d\n",
   strstr(trace, "tracefs_alloc_inode") !=3D NULL);
say("TRACE_HAS_DESTROY_INODE=3D%d\n",
   strstr(trace, "tracefs_destroy_inode") !=3D NULL);
say("TRACE_HAS_ALLOC_INODE_CALLER=3D%d\n",
   strstr(trace, "tracefs_destroy_inode <-alloc_inode") !=3D NULL);
}
if (trace_len > 0)
say("TRACE_DUMP_BEGIN\n%.*s\nTRACE_DUMP_END\n",
   (int)(trace_len > 4000 ? 4000 : trace_len), trace);
free(trace);

{
int n =3D klogctl(3, log, 2 * 1024 * 1024);

if (n > 0) {
log[n] =3D '\0';
say("KLOG_BYTES=3D%d\n", n);
say("KLOG_KASAN_BUGS=3D%d\n",
   count_substring(log, "BUG: KASAN"));
say("KLOG_UAF=3D%d\n",
   count_substring(log, "use-after-free"));
say("KLOG_TRACEFS_APPLY=3D%d\n",
   count_substring(log, "tracefs_apply_options"));
say("KLOG_EXYNOS_SET=3D%d\n",
   count_substring(log, "tracefs_destroy_inode"));
say("KLOG_FAULT_INJECTION=3D%d\n",
   count_substring(log, "fault-injection"));
}
}
free(log);

say("ALLOC_THREADS=3D%d\n", ALLOC_THREADS);
say("READER_THREADS=3D%d\n", READER_THREADS);
say("ITER_PER_THREAD=3D%d\n", ITER_PER_THREAD);
say("ALLOC_ATTEMPTS=3D%ld\n", atomic_load(&alloc_attempts));
say("ALLOC_EINVAL=3D%ld\n", atomic_load(&alloc_einval));
say("ALLOC_ENOMEM=3D%ld\n", atomic_load(&alloc_enomem));
say("ALLOC_SUCCESS=3D%ld\n", atomic_load(&alloc_success));
say("ALLOC_OTHER=3D%ld\n", atomic_load(&alloc_other));
say("REMOUNT_ATTEMPTS=3D%ld\n", atomic_load(&remount_attempts));
say("REMOUNT_OK=3D%ld\n", atomic_load(&remount_ok));
say("REMOUNT_FAIL=3D%ld\n", atomic_load(&remount_fail));
say("WAIT_ELAPSED_MS=3D%lld\n", wait_elapsed_ms);
say("ELAPSED_MS=3D%lld\n", now_ms() - start_ms);
say("KASAN_SEEN_BY_MONITOR=3D%d\n", kasan_seen);
say("KPROBE_WINDOW_HITS=3D%lu\n",
   read_ulong_file("/sys/module/inode_window_probe/parameters/window_hits")=
);
say("KPROBE_WINDOW_DELAYS=3D%lu\n",
   read_ulong_file("/sys/module/inode_window_probe/parameters/window_delays=
"));
say("RESULT=3D%s\n", kasan_seen ? "KASAN_UAF" : "NO_KASAN");
out:
say("INODE_TEST_END\n");
fflush(stdout);
sync();
(void)reboot(RB_POWER_OFF);
for (;;)
pause();
return 0;
}

=3D=3D=3D=3D=3D inode_window_probe.c =3D=3D=3D=3D=3D

/*
 * Timing-injection helper for the tracefs inode RCU probe.
 *
 * During tracefs remount, tracefs_apply_options() walks tracefs_inodes
 * under rcu_read_lock().  The probe is placed immediately after the loop
 * loads the next inode pointer.  If the pointer still refers to an inode
 * whose allocation is in progress (i_ino is cleared by inode_init_always()
 * and only assigned after successful allocation), the handler delays the
 * reader for a short interval.  This is a timing-only perturbation: it
 * does not modify list state, inode state, or any return value.
 */
#include <linux/delay.h>
#include <linux/fs.h>
#include <linux/kernel.h>
#include <linux/kprobes.h>
#include <linux/module.h>

#define WINDOW_SYMBOL "tracefs_apply_options.isra.0"
#define WINDOW_OFFSET 0x301

static unsigned long window_hits;
static unsigned long window_delays;
static unsigned int delay_us =3D 2000;

module_param(window_hits, ulong, 0444);
module_param(window_delays, ulong, 0444);
module_param(delay_us, uint, 0444);

static int window_pre_handler(struct kprobe *kp, struct pt_regs *regs)
{
struct inode *inode =3D (struct inode *)regs->bp;

window_hits++;
if (unlikely(READ_ONCE(inode->i_ino) =3D=3D 0)) {
window_delays++;
udelay(delay_us);
}
return 0;
}

static struct kprobe window_probe =3D {
.symbol_name =3D WINDOW_SYMBOL,
.offset =3D WINDOW_OFFSET,
.pre_handler =3D window_pre_handler,
};

static int __init window_probe_init(void)
{
int ret =3D register_kprobe(&window_probe);

pr_info("inode_window_probe: register_kprobe rc=3D%d addr=3D%px\n",
ret, window_probe.addr);
return ret;
}

static void __exit window_probe_exit(void)
{
unregister_kprobe(&window_probe);
}

module_init(window_probe_init);
module_exit(window_probe_exit);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Timing-only probe at the tracefs inode RCU walk");

=3D=3D=3D=3D=3D Kbuild =3D=3D=3D=3D=3D

obj-m +=3D inode_window_probe.o

=3D=3D=3D=3D=3D build.sh =3D=3D=3D=3D=3D

#!/usr/bin/env bash
# Build the static init, the timing-injection kprobe module and the initram=
fs.
set -euo pipefail

here=3D$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
out=3D"$here/artifacts"
stage=3D"$out/module-src"
cc=3D${CC:-gcc}
extra=3D${EXTRA_CFLAGS:-}
kernel=3D${KERNEL_BUILD:?set KERNEL_BUILD to the prepared kernel build dire=
ctory}

mkdir -p "$out"
# shellcheck disable=3DSC2086
"$cc" -static -O2 -pthread -Wall -Wextra -Werror $extra -o "$out/init"
"$here/init.c"
file "$out/init"
sha256sum "$out/init"

rm -rf "$stage"
mkdir -p "$stage"
cp "$here/inode_window_probe.c" "$here/Kbuild" "$stage/"
make -C "$kernel" M=3D"$stage" modules
cp "$stage/inode_window_probe.ko" "$out/inode_window_probe.ko"
sha256sum "$out/inode_window_probe.ko"

root=3D"$out/initramfs-root"
rm -rf "$root"
mkdir -p "$root"
cp "$out/init" "$root/init"
cp "$out/inode_window_probe.ko" "$root/inode_window_probe.ko"
chmod 0755 "$root/init"
chmod 0644 "$root/inode_window_probe.ko"
touch -d @0 "$root" "$root/init" "$root/inode_window_probe.ko"

(
cd "$root"
find . -print0 | LC_ALL=3DC sort -z | cpio --null -o --format=3Dnewc --owne=
r=3D0:0
) | gzip -n -9 > "$out/initramfs.cpio.gz"
sha256sum "$out/initramfs.cpio.gz"
gzip -t "$out/initramfs.cpio.gz"
rm -rf "$root"

=3D=3D=3D=3D=3D run-qemu.sh =3D=3D=3D=3D=3D

#!/usr/bin/env bash
# Run one already-built kernel in a fresh networkless QEMU software guest.
set -uo pipefail

here=3D$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
kernel=3D${1:?missing bzImage}
log=3D${2:?missing output log}
extra=3D${3:-}
limit=3D${QEMU_TIMEOUT_SECONDS:-90}

mkdir -p "$(dirname -- "$log")"
test -r "$kernel"
test -r "$here/artifacts/initramfs.cpio.gz"

set +e
timeout --foreground --signal=3DTERM --kill-after=3D2s "${limit}s" \
qemu-system-x86_64 \
-machine q35 -accel tcg -cpu max -m 1024M -smp 2 \
-kernel "$kernel" -initrd "$here/artifacts/initramfs.cpio.gz" \
-append "console=3DttyS0 rdinit=3D/init panic=3D1 loglevel=3D6 slab_nomerge=
 $extra" \
-display none -serial stdio -monitor none -no-reboot \
-nic none \
</dev/null >"$log" 2>&1
rc=3D$?
set -e

printf 'QEMU_EXIT=3D%s\n' "$rc" | tee -a "$log"
exit "$rc"
