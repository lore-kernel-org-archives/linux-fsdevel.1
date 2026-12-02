Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174491;
	b=ES6TVFSyCbuJGP+ZtQ776rho22hNO4L1uUnsHfw2l1/xpRywEBSZW8JafzBoG1q6wBUv
	 ce7yrDYYnK6Gyj3vJpxN1krhQQWKTitRYoGbyHOLEIq6E2JzaPqMNufkMv4tN8JzpzjL7
	 AwiQE6Bpzu6Y25XtB6HVNVrnI62MMXdyo/NXU8+pCyRAAwo90ej9w7Kacukvq3nObdk95
	 bVJiFAJK1yZRizpg0TXjZDIRyHmfBOY2lwLJqdrODbql3Cly1KalGccd6E29SaGNJSZXM
	 DNi1sFkx/Tjlij7n77BEZY3QuUGmDlg3vhfzOlohRmER/X0/0X1EnMIUc5sijXkhE0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174491;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sW09cANNEMjyQMQMzSo2G4JSv5hL5cdpKtEOb8mro+A=;
	b=p/28YM6n7f/yvc6+xj8A+bC03PZXmduiVvqqM3syNQVEvVpSGMQ7G2RxHU5DvMi8KB1b
	 GTsU519LbwooKXvDI7Eg29TE7jcMY5IGTcZz00Gxtl8gpKlvfPulTMfcxdFUvFQwTQ6rz
	 WnTIa5rmGh3I/F3Aj2kcfXl50GBlxdWMAI7MdmpAJpnGEnuC64AMpNa5jxR/02KuoFcYD
	 KFpvQ0ytHQDT/SKDHgt43np+Q/g54zqamMSYZeht18rS5LxtOJSM80xYFmle+Lum/XN/x
	 h8rSLUdPjvD51rRHNIuxHKqfZnXdNtLOsolbFobw5RFVRmwf/e0AGy8RyHT3Qbb4YEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZFdSYjEU;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3EA606A322
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 01:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZFdSYjEU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796174491; x=1827710491;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=sW09cANNEMjyQMQMzSo2G4JSv5hL5cdpKtEOb8mro+A=;
  b=ZFdSYjEUBUuXA85U00EQpouhetzMDQrEFXlEC7Y2Yixcj7CYnz8uhIf5
   5qnp2usyQaribcUJYJ9GxsA0Aj7lN4WxQ++GO13/Nt0wDaDROUb6V+ktm
   Krz0LjuD85OIolMeo+LI1hERSdP6Bu9s1td2rkxkUFKR5ijsI3d1pO2oO
   wdEm9PeEuGwmwZNG4fvPiron8TP7dpfSndF+MlsqpIY+OO6ZVo2jeIuTi
   PUEKKAeVWwBBTn1ZB+hjnV0U2KYtr3Os1pF/SdUjfxOr27Ib5Eqegntmv
   9ySSwEF6ZxQqohQfUqui7YCioVmpI+NnyCJC/PRu49vRHaYt6AMA+2BUp
   Q==;
X-CSE-ConnectionGUID: RqrGmF3CS/yav5r0BrDsrg==
X-CSE-MsgGUID: 9WXbLm0zTn6DidyBxNfmEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4921189"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4921189"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 17:21:30 -0800
X-CSE-ConnectionGUID: xjep6RI4QLao9vms/gxdHg==
X-CSE-MsgGUID: O2XQaQMeS6a601qBrfx8hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4838839"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 17:21:28 -0800
Date: Wed, 2 Dec 2026 09:21:24 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Shuai Liu <847807867@qq.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org, willy@infradead.org, elver@google.com,
	syzbot+cc64b6bdf649b54047e0@syzkaller.appspotmail.com,
	Shuai Liu <847807867@qq.com>, yi1.lai@intel.com
Subject: Re: [PATCH] xarray: add READ_ONCE() in xas_find_chunk()
Message-ID: <202612020910.b06ad2ef-lkp@intel.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_26261313EE14D2462CBFF2E64D2AB8226208@qq.com>


Hello,

kernel test robot noticed "INFO:rcu_preempt_detected_stalls_on_CPUs/tasks" on:

commit: 7261a26dbf27afa6d894daa20cfd20a6dd35452c ("[PATCH] xarray: add READ_ONCE() in xas_find_chunk()")
url: https://github.com/intel-lab-lkp/linux/commits/Shuai-Liu/xarray-add-READ_ONCE-in-xas_find_chunk/20261129-150100
base: https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git 4f069ab1ec243e6b60dc438772905855c60774e8
patch link: https://lore.kernel.org/all/tencent_26261313EE14D2462CBFF2E64D2AB8226208@qq.com/
patch subject: [PATCH] xarray: add READ_ONCE() in xas_find_chunk()

in testcase: boot

config: i386-randconfig-141-20250330
compiler: gcc-14
test machine: qemu-system-i386 -enable-kvm -cpu SandyBridge -smp 4 -m 4G

(please refer to attached dmesg/kmsg for entire log/backtrace)


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612020910.b06ad2ef-lkp@intel.com


[  127.996497][    C0] rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
[  128.006070][    C0] rcu: 	Tasks blocked on level-0 rcu_node (CPUs 0-0): P273
[  128.012204][    C0] rcu: 	(detected by 0, t=26252 jiffies, g=13441, q=932 ncpus=1)
[  128.017926][    C0] task:dpkg            state:R  running task     stack:6188  pid:273   tgid:273   ppid:222    task_flags:0x400100 flags:0x00080000
[  128.028151][    C0] Call Trace:
[  128.031404][    C0]  sched_show_task (sched/sched.h:1969)
[  128.035741][    C0]  sched_show_task (sched/core.c:8163 (discriminator 1))
[  128.043617][    C0]  print_other_cpu_stall (rcu/tree_stall.h:300 rcu/tree_stall.h:709)
[  128.047839][    C0]  ? __lock_release+0x48/0x110
[  128.052072][    C0]  check_cpu_stall+0x118/0x1a0
[  128.056630][    C0]  rcu_pending (rcu/tree.c:3838)
[  128.060374][    C0]  ? _raw_spin_unlock_irqrestore (linux/spinlock_api_smp.h:209 locking/spinlock.c:221)
[  128.064544][    C0]  rcu_sched_clock_irq (rcu/tree.c:2749)
[  128.072294][    C0]  update_process_times (time/timer.c:2476)
[  128.076305][    C0]  tick_periodic+0xc0/0xd0
[  128.080626][    C0]  tick_handle_periodic (time/tick-common.c:114)
[  128.084512][    C0]  ? sysvec_hyperv_stimer0 (x86/kernel/cpu/mshyperv.c:192)
[  128.092780][    C0]  __sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1051 x86/kernel/apic/apic.c:1068)
[  128.097308][    C0]  sysvec_apic_timer_interrupt (x86/kernel/apic/apic.c:1062 (discriminator 1) x86/kernel/apic/apic.c:1062 (discriminator 1))
[  128.101825][    C0]  handle_exception (x86/entry/entry_32.S:1044)
[  128.105854][    C0] EIP: lock_is_held_type (locking/lockdep.c:6001)
[  128.113584][    C0] Code: 0f 94 c0 0f b6 c0 eb 0a b8 01 00 00 00 31 d2 31 c9 c3 8d 65 f4 5b 5e 5f 5d 31 d2 31 c9 c3 55 89 e5 57 56 53 83 ec 10 89 45 ec <83> c8 ff 83 3d 0c 7a 7f 43 00 0f 84 97 00 00 00 89 d3 8b 15 24 61
All code
========
   0:	0f 94 c0             	sete   %al
   3:	0f b6 c0             	movzbl %al,%eax
   6:	eb 0a                	jmp    0x12
   8:	b8 01 00 00 00       	mov    $0x1,%eax
   d:	31 d2                	xor    %edx,%edx
   f:	31 c9                	xor    %ecx,%ecx
  11:	c3                   	ret
  12:	8d 65 f4             	lea    -0xc(%rbp),%esp
  15:	5b                   	pop    %rbx
  16:	5e                   	pop    %rsi
  17:	5f                   	pop    %rdi
  18:	5d                   	pop    %rbp
  19:	31 d2                	xor    %edx,%edx
  1b:	31 c9                	xor    %ecx,%ecx
  1d:	c3                   	ret
  1e:	55                   	push   %rbp
  1f:	89 e5                	mov    %esp,%ebp
  21:	57                   	push   %rdi
  22:	56                   	push   %rsi
  23:	53                   	push   %rbx
  24:	83 ec 10             	sub    $0x10,%esp
  27:	89 45 ec             	mov    %eax,-0x14(%rbp)
  2a:*	83 c8 ff             	or     $0xffffffff,%eax		<-- trapping instruction
  2d:	83 3d 0c 7a 7f 43 00 	cmpl   $0x0,0x437f7a0c(%rip)        # 0x437f7a40
  34:	0f 84 97 00 00 00    	je     0xd1
  3a:	89 d3                	mov    %edx,%ebx
  3c:	8b                   	.byte 0x8b
  3d:	15                   	.byte 0x15
  3e:	24 61                	and    $0x61,%al

Code starting with the faulting instruction ===========================================
   0:	83 c8 ff             	or     $0xffffffff,%eax
   3:	83 3d 0c 7a 7f 43 00 	cmpl   $0x0,0x437f7a0c(%rip)        # 0x437f7a16
   a:	0f 84 97 00 00 00    	je     0xa7
  10:	89 d3                	mov    %edx,%ebx
  12:	8b                   	.byte 0x8b
  13:	15                   	.byte 0x15
  14:	24 61                	and    $0x61,%al
[  128.126904][    C0] EAX: bdfd0ddc EBX: 00000000 ECX: 00000020 EDX: ffffffff
[  128.132168][    C0] ESI: bdfd0dcc EDI: bdff7720 EBP: bd985dcc ESP: bd985db0
[  128.137356][    C0] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00000282
[  128.142911][    C0]  ? dentry_name (vsprintf.c:929)
[  128.146770][    C0]  ? sysvec_hyperv_stimer0 (x86/kernel/cpu/mshyperv.c:192)
[  128.150956][    C0]  ? sysvec_hyperv_stimer0 (x86/kernel/cpu/mshyperv.c:192)
[  128.155173][    C0]  ? lock_is_held_type (locking/lockdep.c:6001)
[  128.163355][    C0]  lock_is_held (linux/lockdep.h:249)
[  128.167228][    C0]  xa_entry (linux/xarray.h:1226 (discriminator 3))
[  128.170871][    C0]  xas_find_marked (xarray.c:1528)
[  128.174932][    C0]  find_get_entry (filemap.c:2116)
[  128.178805][    C0]  filemap_get_folios_tag (filemap.c:2382)
[  128.182994][    C0]  __filemap_fdatawait_range (filemap.c:522)
[  128.187290][    C0]  ? validate_chain (locking/lockdep.c:3865 locking/lockdep.c:3920)
[  128.199120][    C0]  ? mark_lock (locking/lockdep.c:4775)
[  128.202891][    C0]  ? __lock_acquire (locking/lockdep.c:5288)
[  128.206882][    C0]  ? lock_acquire (linux/srcutree.h:387 linux/srcu.h:648 linux/srcu.h:752 trace/events/lock.h:23 trace/events/lock.h:23 locking/lockdep.c:5905)
[  128.210982][    C0]  file_fdatawait_range (filemap.c:604)
[  128.215106][    C0]  sync_file_range (sync.c:275)
[  128.218826][    C0]  ksys_sync_file_range (sync.c:356)
[  128.222337][    C0]  __ia32_sys_ia32_sync_file_range (x86/kernel/sys_ia32.c:108 x86/kernel/sys_ia32.c:104 x86/kernel/sys_ia32.c:104)
[  128.226522][    C0]  ia32_sys_call (kbuild/obj/consumer/i386-randconfig-141-20250330/./arch/x86/include/generated/asm/syscalls_32.h:315)
[  128.230212][    C0]  __do_fast_syscall_32 (x86/entry/syscall_32.c:79 x86/entry/syscall_32.c:286)
[  128.234153][    C0]  do_fast_syscall_32 (x86/entry/syscall_32.c:311)
[  128.237932][    C0]  do_SYSENTER_32 (x86/entry/syscall_32.c:349)
[  128.241431][    C0]  entry_SYSENTER_32 (x86/entry/entry_32.S:835)
[  128.245201][    C0] EIP: 0x37f7f10c
[  128.248245][    C0] Code: d2 74 05 c1 e8 0c 89 02 8b 5d fc 31 c0 c9 31 d2 31 c9 c3 90 90 90 90 90 90 90 90 90 90 90 8d 76 00 51 52 55 89 e5 0f 34 cd 80 <5d> 5a 59 c3 90 2e 8d b4 26 00 00 00 00 8d b4 26 00 00 00 00 58 b8
All code
========
   0:	d2 74 05 c1          	shlb   %cl,-0x3f(%rbp,%rax,1)
   4:	e8 0c 89 02 8b       	call   0xffffffff8b028915
   9:	5d                   	pop    %rbp
   a:	fc                   	cld
   b:	31 c0                	xor    %eax,%eax
   d:	c9                   	leave
   e:	31 d2                	xor    %edx,%edx
  10:	31 c9                	xor    %ecx,%ecx
  12:	c3                   	ret
  13:	90                   	nop
  14:	90                   	nop
  15:	90                   	nop
  16:	90                   	nop
  17:	90                   	nop
  18:	90                   	nop
  19:	90                   	nop
  1a:	90                   	nop
  1b:	90                   	nop
  1c:	90                   	nop
  1d:	90                   	nop
  1e:	8d 76 00             	lea    0x0(%rsi),%esi
  21:	51                   	push   %rcx
  22:	52                   	push   %rdx
  23:	55                   	push   %rbp
  24:	89 e5                	mov    %esp,%ebp
  26:	0f 34                	sysenter
  28:	cd 80                	int    $0x80
  2a:*	5d                   	pop    %rbp		<-- trapping instruction
  2b:	5a                   	pop    %rdx
  2c:	59                   	pop    %rcx
  2d:	c3                   	ret
  2e:	90                   	nop
  2f:	2e 8d b4 26 00 00 00 	cs lea 0x0(%rsi,%riz,1),%esi
  36:	00 
  37:	8d b4 26 00 00 00 00 	lea    0x0(%rsi,%riz,1),%esi
  3e:	58                   	pop    %rax
  3f:	b8                   	.byte 0xb8

Code starting with the faulting instruction ===========================================
   0:	5d                   	pop    %rbp
   1:	5a                   	pop    %rdx
   2:	59                   	pop    %rcx
   3:	c3                   	ret
   4:	90                   	nop
   5:	2e 8d b4 26 00 00 00 	cs lea 0x0(%rsi,%riz,1),%esi
   c:	00 
   d:	8d b4 26 00 00 00 00 	lea    0x0(%rsi,%riz,1),%esi
  14:	58                   	pop    %rax
  15:	b8                   	.byte 0xb8


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261202/202612020910.b06ad2ef-lkp@intel.com


--
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

