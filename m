Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386819;
	b=BIZmJY7U85+5z+2PrOCwRNymTR8pacZ931b+feDRx8bA/PtEAibSXVgWeG8RMPzRVORL
	 rGPcrI67o8eS9lu7S0CsdDP8yNJVhatPxngPTjr8rS6jtKfd9SIj3ZDGDzKRax6y35nsN
	 eBEtBGgwd3r5AWNEdvIuyRYNoXnHEiFxVEShavFuA3Vmz+M6UiZTZStM5MJAwR4AZ6Z2p
	 IddwQsd+tIIoMPp7mZHoN8hkKTuO0Zk8exdEsre65n7ttMU2Rrl30OO2ckBmZYtK7lwai
	 Hz0jfelg/Jzd5jG5eBv+cA44sDSDSs361ZUOBA+Lf7peWO3Qu8/EF6Rau4MODW8f1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ydWGVx5CaX/KIyN20QtNltZYDgXB0HdBatdEVGvWv+c=;
	b=WpM0jhdfCCyaVMnSVJrcy7xR48Zq03J+ZMrKIgnXyKPjOlGs8NMamKMKcqkMurjcAfa6
	 Ke0vdrHytlcIEL6px2Z8JiO0jTKZ2NIiFVpY7YgbEM6CYNj6waYr80rEWr03J56hndMaR
	 +vBXlsoSdhb302mYbUcVkZIZhk0tDYH+jxJqP8KzKGxHIAFms5TuthNhbh2Q0QKV4ipcU
	 2uFsm6nnAaYIV6MqZ69UsD7fXW0JnLnwstFVT4hk46BfusJ0WPmOQg5T8Ipq7yfJJ2j8H
	 aYQZ3DtPI9+rWL3D1ftQRXW9JflWT3JFFEymGCHssn6CDYdRpvuA6K4Q9mbOm/DEiCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ovZrwQ7N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DCB606A322;
	Fri,  4 Dec 2026 12:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ovZrwQ7N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52211F000C2;
	Fri,  4 Dec 2026 12:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386819;
	bh=ydWGVx5CaX/KIyN20QtNltZYDgXB0HdBatdEVGvWv+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ovZrwQ7Ny6geNPAyPONUXcT+yeOLDAnoA2sPB52pdxYmjjLvL5ID08rBvSGFw7QDL
	 H+M1P5/Uy22emsV7LrQV+h+y6+1pSxU3V4l8uzY32NPHRCLHoSVg+rd2w6YL4g/Ng1
	 Eg5bCF5YHtdGHkHR0Ry2f0yV0JeLHE83IL0zAwgo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.6 1128/1167] tracing/filters: Handle out-of-range CPU for OP_NE in cpumask comparison
Date: Fri,  4 Dec 2026 19:09:15 +0900
Message-ID: <20261204100731.570483677@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit 87e0a196153e983a4d95903e7422b7d766cd37cf upstream.

In filter_pred_##size##_cpumask(), if the event's scalar CPU value is
out of range (cpu >= nr_cpu_ids), it unconditionally returns 0.

However, if the predicate operation is OP_NE (e.g., field != CPUS{0,1}),
an out-of-range CPU cannot match any valid CPU in the user-provided
cpumask and the condition is satisfied. Returning 0 produces a false
negative.

Return "pred->op == OP_NE" instead of 0 when cpu >= nr_cpu_ids.

Cc: stable@vger.kernel.org
Fixes: 3cbec9d7b93d ("tracing/filters: Enable filtering a scalar field by a cpumask")
Link: https://patch.msgid.link/179323787340.740114.14434420599496956193.stgit@devnote2
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace_events_filter.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -756,7 +756,7 @@ static int filter_pred_##size##_cpumask(
 	unsigned int cpu = *addr;						\
 										\
 	if (cpu >= nr_cpu_ids)							\
-		return 0;							\
+		return pred->op == OP_NE;					\
 										\
 	return do_filter_scalar_cpumask(pred->op, cpu, pred->mask);		\
 }


