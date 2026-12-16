Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440232;
	b=zDhD9Xtiyr9zaZOFt8LVoEIGucc2AWvRtZCtcDcYOkFVBion0ZbBjI4wbh3XuCvM0bPM
	 Ftr7ExStnXKtDdqWLonnbvxKnGapBkxEEAqjxShpNDENDMduWODFzxKL6uAmgNiSXNCjv
	 eADG7qSAvbr/fgr0C0wAvkGJT7WFL2/47bYzQExziS9VE8gcqFIELTYrZyc0jxlJvZpU3
	 +mfSZue0DIXS1Ik/Tpf/KEgJbaRFXtH/uGv/BR4hr2qhzSJNWpOBKun5lry9Hn1ei1gxH
	 9Ra6xbs/GfxhCSKonsvlP0kSQhyRFhBvqxaom0OujpaRKYnWl5qV4DKKQFuASeMyzVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1j7LGKP1vDIrxgW5PAd6bqZRRA73k4C8dr8Jhc6Pfy4=;
	b=A3DsF72Y1oXEwKd7MrbBxjPX+mxKlpLzkc8K+W91Jr10PZ7NGBmL1WrnBjuP5UYpk0pO
	 CYNNHeqql1i9KCMopcaUjEzmiD/3PSW6gdEQ51wdc/wkHQosQJ4uQNd1IMkjmnl5G/ImP
	 Rk5KMtnF4VKSBLWpY63p93Lr5TRiWCUdNLENflGAj7YDEIjyPo4ol6G4kDxQZpem8L9E4
	 l3QNAzIxSt1PJweyFxf9EZwP3B39emA22iqhUSsEYPuAqsatU9BY88iZdSUFGUbisOdVG
	 ga/FZQr7ijJYx2WWJyrKdQQfI+dKdnU1i8TEccIhIqJOalC4plXyn0YJxpPxR67I1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dEsIHMUN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B43960A380A;
	Wed, 16 Dec 2026 16:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dEsIHMUN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A46301F01566;
	Wed, 16 Dec 2026 16:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440232;
	bh=1j7LGKP1vDIrxgW5PAd6bqZRRA73k4C8dr8Jhc6Pfy4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dEsIHMUN0ecXHkz0BOa3WsoBIafwmHZ9WmNq9m0U904AulIQjFHYpln2/2Vz6YPmB
	 JqI1f73v5PRauFqwNr78cL++d/C5pDRXAkuWO+GCmMA0PaJnV50llyD1LhTpdewB7A
	 Oyi9E0b8M1TRPZWfGAmOB2VOllfG9SOxLt3nK6xU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 979/986] kprobes: Do not disarm unhashed optprobe on dispatch
Date: Wed, 16 Dec 2026 15:53:58 +0100
Message-ID: <20261216145352.465721166@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mani Tofigh <mt4022@columbia.edu>

[ Upstream commit ce9bc14902d1c27b6c0eac25666e2516e13f2b19 ]

A new probe at the address of a force-unoptimized probe can stop
firing.  When unoptimize_kprobe() force-unoptimizes an unused probe it
disarms and unhashes it, but the next dispatch disarms it again.  If a
new probe was registered at the same address in the meantime, the
second disarm clears the new probe's int3.  For a module address the
same disarm would write to freed module text after rmmod.

Skip the disarm for unhashed probes since they're always disarmed before
they're unhashed.  With the fix, the new probe fires.

Link: https://lore.kernel.org/all/20261105-kprobes-optprobe-state-v2-2-7a2f5290baa0@columbia.edu/

Fixes: 06e0d3b89da1 ("kprobes: Make optprobe optimizer multi-generational and asynchronous")
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 60d7b31ffca3 ("kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/kprobes.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -633,8 +633,12 @@ static void do_unoptimize_kprobes(struct
 	list_for_each_entry_safe(op, tmp, free_list, list) {
 		/* Switching from detour code to origin */
 		op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
-		/* Disarm probes if marked disabled and not gone */
-		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp))
+		/*
+		 * Disarm probes if marked disabled and not gone. Unhashed probes
+		 * were disarmed before they were unhashed.
+		 */
+		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp) &&
+		    !hlist_unhashed(&op->kp.hlist))
 			arch_disarm_kprobe(&op->kp);
 		if (kprobe_unused(&op->kp)) {
 			/*


