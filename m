Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382770;
	b=0SCZtfiPyLnt9zHP6dy7JsG0jZwVHiSG6IAJaxhxKpEoK3KANMc4W6Q5Dfw3YCGNifIu
	 iBw1/OkdBRzgMo7aMvzNmFrH5zkDFdFFhUuRM2SvQVZIEc/3bhY9y839ryUfas/KKTQz8
	 xJA0zMoRsAixUUmz+gO7jxLs448rf1knE1Toax1XzeiF2M8iEs1bw8byQgkEyXOyHx0Wy
	 ltgZ2fqHnFhbyTJ+RsY9lNSEmRjZLoRnvnT3R3h1inBZqdxv5RGbdlh2mdGTqYchT1IZP
	 YbmIEbxCl1Jsdnn2J5w7tcr1RaAT7nSG+EDuuIFDySTtlLXUQbJxYy/ypqGOsFEvPDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=93e99csS5Dt/v8Biuo1Vg/UbBuLnP79oUDAQjyUTROo=;
	b=H+GPVH5R1WQJBhl3GmKq/tY89bB+vbKdjFevUCTf6CiqEAx7U4c3LH4qgrQgjp/1Coxu
	 22N/15vrd6NooMwnt/nbCpMbaqfihwjvxcoOS8FUzr1TlU8v2nHIiX/PRupwd4IdMcYtp
	 iA2XoEuP/GmMUc3PeMZmtL1QxmAsP7y+aECRp+oipbCo+tYq/uT2CZguTkTwrPGQp9zZK
	 7UvXSIyY6h2GUObPqdoH7ZmbJwNJDjWP0iwVcb3gPoCi7WzWFPWb7JeXwBcThXsf0SwRZ
	 Nj5JgY6Q5HXgzZWDmN/UjOBPkkCxF2du6rzqbytEqQcVYJqpkUkpkIXpsnPJ9T/otJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kxMdfb3h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2A1606A32C;
	Fri,  4 Dec 2026 11:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kxMdfb3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B93E1F000CE;
	Fri,  4 Dec 2026 11:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382770;
	bh=93e99csS5Dt/v8Biuo1Vg/UbBuLnP79oUDAQjyUTROo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kxMdfb3h7UoklVcBwqJgjsZOycyaDvVeHMq66p8Y89V/qQQ7xdQj+OaqCj1RQoQOG
	 ccWwDpNt37nJaBvRSVHXWumyjKsK1M0iFvWJGfoBTBVd7dUxHpjUopsg7HfKaXsiAQ
	 tUzK6WU/Vuv1+5/i5e3yLXAvCCAjS7brz7m/Vxkc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.18 595/703] tracing: Take trace_access_lock() in tracing_buffers_ioctl()
Date: Fri,  4 Dec 2026 19:08:14 +0900
Message-ID: <20261204100643.579660417@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Vincent Donnefort <vdonnefort@google.com>

commit 2891516d90b4dc9d41aa55fde08882e40c7c0336 upstream.

tracing_buffers_ioctl() calls ring_buffer_map_get_reader() without
trace_access_lock, breaking concurrent readers. Take trace_access_lock()
around ring_buffer_map_get_reader(), matching the other consuming
readers.

Cc: stable@vger.kernel.org
Fixes: cf9f0f7c4c5b ("tracing: Allow user-space mapping of the ring-buffer")
Reported-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Closes: https://lore.kernel.org/all/179485165154.2547186.6129837870360499372@gmail.com/
Link: https://patch.msgid.link/20261117082932.3441173-1-vdonnefort@google.com
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -8740,8 +8740,12 @@ static long tracing_buffers_ioctl(struct
 				return err;
 		}
 
-		return ring_buffer_map_get_reader(iter->array_buffer->buffer,
-						  iter->cpu_file);
+		trace_access_lock(iter->cpu_file);
+		err = ring_buffer_map_get_reader(iter->array_buffer->buffer,
+						 iter->cpu_file);
+		trace_access_unlock(iter->cpu_file);
+
+		return err;
 	} else if (cmd) {
 		return -ENOTTY;
 	}


