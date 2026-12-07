Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681779;
	b=IZzJijV4jYhjeTyLReEnP34rcmGgqhAF//st2C/dwNLdpbr7nsDlGu5Z7Z2v7/vZy3V4
	 gOU02ITKl2a8EbITygSx70NreiyOsASMiGEuJEjyoNxJiTqnrmthlX3PoWNxVSLcevbWM
	 QqB8lkNJANxCb1HsEP3t+6UCK7zUmtsRZL8M30O3iAGkowAvGB0LwT8nJ66oKQgamhAdq
	 UltasFrAwMKtHPzld+ivZCLJefWRRh2M2JK2PFt0kW7jrURSoUjGPLFO/Lp8HDFbQzKFq
	 reJ4NYchrMppHcKT2B9/UfNkniGxLVNdsuEHwzS0eFw4JaGU76FUCLxB/QXzdCo/1XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681779;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=I5AON47JrpmuogVtv+f8LS7WRw0V4WvkNNHimG5AhDI=;
	b=1+ykEQbj9uGqLONgrSy9OtB+RYimW7EL/+abACh/a8v8dEDzA9ihln7d1stFkUefiKHh
	 ThHIVi+cF+ng1ZYWhtmhSjXvntKHZsZJt+0iq6O3CQBPVIzTOmTpqJAIUF/Oi31mS3CWG
	 fzF1nyCzg/pbolqh6LHzR/qrHckAIEocGHLfXMLI6CUhYGF++VnPuawPYqOHwhlFJtjwG
	 g8Eubrv14nzrPrXIY2MolNwh38+fG5qYb23XcNBYGRqVpojJwLq0Orn7SxK3DGd/LFTij
	 RVeeS9U+ugC1f6y8d+kxgfWeMTq9R1TvGeN/bTkHbi8bEA8e+8S/e5oXpW7glbKTAMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EKBhKlTz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.1
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012001.outbound.protection.outlook.com [40.107.200.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DEB606A31D;
	Mon,  7 Dec 2026 22:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EKBhKlTz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CvVd8yC24RuxQibBOfpNy8FKvCnMBnFGm7KESCbr9+1pN3Tsd/YHL3Go8HpnKfp6IgTN+JrD/XEBEJsirkH5iMQKhyCnygU0VIAJxfABOiHAvDg/IzGXt1decCNHAh/22gXf10vcfaXXxErXbvUQxpPDr5bFp1WrUdCz/6nqRPb/avp+H9E+ZprK0SVBveg2ug38CFlp2sjZybsrN8sVaXz8NcSx8n1EnULS6bpFoXNFqq3udsdsUOVNC3FcCYl27axjXNFYJiOycwmN0hVamArslH3i8kuCnKtA9LmyP0t9TehnTwn0jnf6+xUSkI0s6Cvm4UGs+K9xxSeqfOlahA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I5AON47JrpmuogVtv+f8LS7WRw0V4WvkNNHimG5AhDI=;
 b=BHg/UMAS+c4Piv9Egly8LKQNx8mhi5pWJGB8JutfZYM/LFC4lveFZ/qS3+G2WFO4w6EM4pvYqDD0e2Kcd+tAZMFKTiQqA2S75bFV3tknlgRAB3ApxWG4J9fKNat2ngq7nbT1xURGWabVnBdxSDZcjLXAAvot7wbqTOcn7TDE+UolwiYbxEYivFQzxuPmweoamddav6K1KJfGlUayk9AhxobFE6E9u/h2WCHVh5jD0/h4kM+7GH8anFbAYOWSw98/uAtPGREmaKhNhUpSNfhnc8sua//IlNOkgBBU11Ag7sT66Vj4mcP2bdwjcvd6jSYX6ySzady0TbFj5DSmNpomZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I5AON47JrpmuogVtv+f8LS7WRw0V4WvkNNHimG5AhDI=;
 b=EKBhKlTzp2k2htZpSIoz+ucImNbcpD3NgV0mvIlIqoAg9plSCss4gJZnH24WD8E5YnC3YXrJTkbGL4t8RSkmlWUrIYUoQsjwFELvcIZxIZi1WBcEG0CbJTBsuQ7CbtHB/C5k3s47aUZ3kQtj1clea3FrYE0rpsZ2iXVZ2lfPGYI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 CYYPR12MB8989.namprd12.prod.outlook.com (2603:10b6:930:c2::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 22:16:09 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:16:09 +0000
Message-ID: <1fb78539-2710-41fd-9252-a301f764b488@amd.com>
Date: Mon, 7 Dec 2026 16:16:08 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
Content-Language: en-US
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>,
 linux-integrity@vger.kernel.org, Peter Huewe <peterhuewe@gmx.de>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-acpi@vger.kernel.org
References: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
 <2ee33c62-5767-4a21-9c83-fd64a671ce00@amd.com> <axcvg2JTSQShx2pZ@kernel.org>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <axcvg2JTSQShx2pZ@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH3P220CA0001.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:1e8::23) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|CYYPR12MB8989:EE_
X-MS-Office365-Filtering-Correlation-Id: a16d6d7a-831b-4215-570b-08df54afb233
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|5023799004|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261021123027099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	G7CKvpnw1hNzjaACXOtpwq0YT8uhoM004Ujs9YWtJsM3WxD+hvW4oHco9chUJcuHKyWVsUQ2e/+Osv8O4x2vd+g53SOYfBY+gXfDFnM4QCYs1IePxF6wbGxF+KT6ZSTZNWORCrcJx37xUNWEM25H+/Qt70rSmH7gf6mqyC9LDMUC5I/DBPC6qvxtkCPo2/QaNRBCX5xrclPiTz4O+e1c/Y3rFx9/tRWP9864PyZrejij285TABg9l6pL3KH4GxUhYl80vqJyN0FCgGU2Q75WWxkI/dRb0+p9OEb5FikPFkGg2XOXAbzL+5/jd154Ew5xUhNX7ublcNcEHm97mps61rP+Mn38kw3HGMHoc40wiZfcLZoygrCiNDny36Vy/9AncAuW+PrWKq8wdCbKXFcsuF5idz5jCGxxSs4ov1/wl9sicXIaRFsWc54o0DXSOep7Tfr0MlMPtqZRCXtvIPyHZLqBnLe/T63TAmZzRxecmIf8RlkdquyTH8S7Xbq95exM5Hgvrk1om6Ghwhpk6UIw0B7rQW368jRVZx5VlpnkmsS4rV/03pB03z/cwDDB+5Lrq/U+lr4kErQNZs+43pWYLZvmaOFtYUhf9AvIvQZCWdcjHIIyzndJRbYuEErtbv4Rji4sO89yki4FIRKnCP3AzWQI5SbQAYjxxT0zHkKRG6E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(5023799004)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261021123027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WWFlSG43ODlHUkE4MGdLTGxWQ3RqWHozeFhxWitOUU1VSjBycTJoRWV0QmZn?=
 =?utf-8?B?cy9Sc3NoZHFxNUVGdUJ1dGZ1WDhzdmRYd3RWVU1WdDM5cVJESHIrekxCeVJt?=
 =?utf-8?B?a2pScG16ajkzQWpOcWQ3Y0lpamtFSk9nL1N4alhCL0MrZEU0clRXRjdKbTZD?=
 =?utf-8?B?WU1EUFRQUGxRdzd1alZWckgrWFNydVlkOGxlWDB6eTJpQ3gzVGhjY0ZZWnJT?=
 =?utf-8?B?N1R5N3Q4SDVQallHWjdrQVFmV2kvVGFMc0V4a21TV3ptNlJ3VWJaMDN5RkVC?=
 =?utf-8?B?TS9uREdwZ1B4RWloTXpUakMxQXlKbUF2Q0pzQmphY1ZLQjU0T3ZGRnhUaTV0?=
 =?utf-8?B?QTBzSmthQTZmbmU2SnhiNzNURFd2OXUzK1NHNVJpamRYdXZsamV3MWhkOFNM?=
 =?utf-8?B?OGttaVpBN25zWTZtSGluME9DbVV3bk83eHVYTlZZaUxnZDlud3NYdW5Oc2Nw?=
 =?utf-8?B?VjZCSEt3Z1hSZTdDUlRqdVA3U21wd2dQdC9vRVVMVWtlZjFVUGxlQnZzcXp4?=
 =?utf-8?B?R2FSYXRSU1JsTVZCUmY4eEwxYVM2MmQ1UDJDNjU5YldBQkNPdVcyanZiUG96?=
 =?utf-8?B?dHBQODlJcnYxKzU3UXJqdnNkdWVmZlRGdzR0cExrdUE1RE9WbVhqOGFad0li?=
 =?utf-8?B?Y0VUUHRreWE1RzdVeDFUSE5XWGxzTzNvUFpjSU1zcDI3eFFpeGg0cTMrRitm?=
 =?utf-8?B?VWdsaG1Kc3RZQVFVRTBpQ0lWT0srLzdaT1lGTzBqTnFPenNvOUVuS3Q4elBH?=
 =?utf-8?B?bVAxWVZhOEEvTlVlb2F5WWlvNG4wSVEwTm1KcE5xQit5bUQ1MHVOTzJSaEJM?=
 =?utf-8?B?WkpVZVliRkRrcStHWXN4alJXcTVmRjFzMlVXRWIrdHVpMnRuY2NIWlNoWDFI?=
 =?utf-8?B?UjdrMFlob3pma2IyL283bGJsSnJnZmxEWHErdDhLd0ZYOThHenVPYzJsOXNZ?=
 =?utf-8?B?ZlptczAyaVhjdFZyQVdzeWNrSzE3L1VvR1dYUDBxemZITEgzc1p5RXZRVUht?=
 =?utf-8?B?OXA5c0huRVFtT2Vrb0Z4S084TnlZa3ZEVVNGb3BwRjUrWFJjUlRPMmVHZTRm?=
 =?utf-8?B?TTNDZ0VCT2o0N2dkSlFsVU1DTVBUUll6S0JQbk1nbFF5Uk1zR1N0YzlGMTNv?=
 =?utf-8?B?K3JvWXp3djJKRElrUTh2VVE3QUh4RTB0dVRzcWxuWVFzQkJLbUJ0d1IzL2h6?=
 =?utf-8?B?TGo4TUVxSnVuWGs3TzB3QzVTa3YxTnF5KzY0Sjg4WXVOVlBoK0FjSlFobGRv?=
 =?utf-8?B?WkJNaHRBdzBxKzUxYldhcVp3QTE5R0s3a2Z4blZQVjVhS0hlZVAyU1FHU1Qz?=
 =?utf-8?B?ZGszQXBwUUt6ZkZ4eVBWUDlGYkxzWWw2eGIzRXhteGVTaEkvcEF6WDhqb3Fh?=
 =?utf-8?B?SGxvQ1VzK1Eyd1F4SlQxOUMwTEVOUlkwNDNMQWFJdTJGUnZlS01VclVLbVZU?=
 =?utf-8?B?L0JFRC9DOGF0SUQrK1VHTHFZdFhJNVFnK1FEYzVnNnpNejVUL01DMDVYVEZr?=
 =?utf-8?B?c2FBVUxVSVFPKzBpZk9PYVdMVGpWelh1MFpGcGovdmcrazNnNjI5d2o3S04w?=
 =?utf-8?B?OFpaSk5TNmluTm1TMC9lcm1ZdGpVeWlmaG5wOXFEVmVsVlJES2lxSUMzcjFN?=
 =?utf-8?B?MUFHQVVLRVBRaE1jZWpkN05wY2J6RU9tVWVrUU56K3lTQUc3NjJyNURhK1Ay?=
 =?utf-8?B?ZW8zSjV5ZlF3NS9iNzhrYm55K1Q0UE9QcExLRStHZG5qR2NOeTRPT2M1VGtr?=
 =?utf-8?B?SVIvbFFhVnlpZWpuNTllbkhPbVRhWTg1R3BOK0xsUFFWOXJZYTdhT1loNGE4?=
 =?utf-8?B?Nm9rTys3ZHMxS1hNWUhSOUlhR3ljZThuUXU5K1hOSE91NFpsWHZjbGkrQXBW?=
 =?utf-8?B?azBwVFl2am5nN2dxR014ZGpldmNhcTFydGoxbk5mbWVDOHJ1eGd6MkRydGNz?=
 =?utf-8?B?SmFZbDVSWlhjVHJrOUplcHlLSmI4aTRsbHVVekRmNll1V3dGS2FFODkySjY3?=
 =?utf-8?B?Y09hOEtFVW5DNnEvemNRaDNvVmNLSTF3aGg3cWVyd0pGaHRvSFl4UEFvVXdQ?=
 =?utf-8?B?YkwyRUZWelNNZDBpR0lzOC9KR3VjTEk5alJQZXRJM01Oc3lPaVhacW5oelBL?=
 =?utf-8?B?OXlOMHJpeEhJZ3ZJb2k3TS9zWUlKd2tIempWL0xCWHVZcVNzRDJ5WlN2cTdY?=
 =?utf-8?B?N1Zqb1MrTHprOHJWMGZteUdjQjZMbFBMVENYQTRSeWx6MDIrVDI0b3p4aTI5?=
 =?utf-8?B?R2c2WGxGMmxpa09jWE5yQ2tQQVo1azRoL2tBNlpVMXZVVitKcEZvTE5zdmxW?=
 =?utf-8?Q?HIA7XRjdhxxi0NpW7t?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a16d6d7a-831b-4215-570b-08df54afb233
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:16:09.6928
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j6aLxr9Cux2oQ/ZdYiBs4xqvTzVnEWCf5IE6rFEMyRpWH9d+0f0HyavhpSOOc3zYR61Mpzu5YIjThTAam06kBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8989



On 12/7/26 16:13, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 03:52:06PM -0600, Mario Limonciello wrote:
>>
>>
>> On 12/7/26 15:32, Nasrollah Hilmi wrote:
>>> Hello,
>>>
>>> I am reporting a firmware/driver interaction bug affecting the AMD fTPM
>>> on the HP OMEN Laptop 15-en1xxx (motherboard 88D1, AMI BIOS F.30) across
>>> Linux distributions, where every single TPM 2.0 command incurs an
>>> unconditional ~506-508 ms delay on Linux (adding ~56 seconds to boot and
>>> ~9 seconds to shutdown), while working normally on Windows.
>>>
>>> Hardware / System Info
>>> ----------------------
>>> - System Vendor:  HP
>>> - Product Name:   OMEN Laptop 15-en1xxx
>>> - Product Family: 103C_5335KV HP OMEN
>>> - Product SKU:    3B7M9EA#ABE
>>> - Board Vendor:   HP
>>> - Board Name:     88D1 (version 75.75)
>>> - BIOS Vendor:    AMI
>>> - BIOS Version:   F.30 (10/21/2025)
>>> - CPU:            AMD Ryzen 7 5800H with Radeon Graphics (family 0x19,
>>> model 0x50, stepping 0x0)
>>> - Kernel tested:  7.3.6-11-omarchy (also reproduced across multiple
>>> other Linux distros/kernels)
>>> - ACPI TPM2:      ACPI: TPM2 0x00000000B69D5000 00004C (v04 HPQOEM
>>> 88D1 00000001 HP 00000000)
>>> - ACPI Device:    \_SB_.TPM_ (_HID: MSFT0101, _UID: 1, driver: tpm_crb_acpi)
>>>
>>> Symptoms
>>> --------
>>> With fTPM enabled in BIOS, tpm_crb_acpi probes with no errors or warnings
>>> (only the expected AMD hwrng quirk: `tpm_crb_acpi MSFT0101:00:
>>> Disabling hwrng`).
>>> However, every single TPM2 command (GetCapability, SelfTest, PCR_Read,
>>> PCR_Extend, NV_ReadPublic, FlushContext, etc.) takes ~506-508 ms:
>>>
>>>     - tpm_crb_acpi probe (4 cmds):             2.018 s  (~504 ms/cmd)
>>>     - IMA boot aggregate (11 cmds):            5.566 s  (~506 ms/cmd)
>>>     - systemd-pcrmachine + tpm2-setup-early:  20.213 s
>>>     - systemd-pcrproduct + tpm2-setup:        14.728 s
>>>     - systemd-pcrphase-sysinit (9 cmds):       4.565 s  (~507 ms/cmd)
>>>     - systemd-pcrphase (9 cmds):               4.564 s  (~507 ms/cmd)
>>>     - systemd-pcrlogin@1000 (8 cmds):          4.064 s  (~508 ms/cmd)
>>>     - Shutdown systemd-pcrphase (18 cmds):     9.127 s  (~507 ms/cmd)
>>>
>>> Total boot time exceeds 70 seconds (vs. ~3.6 s userspace boot without
>>> the delay).
>>>
>>> Root Cause (Decompiled DSDT)
>>> ----------------------------
>>> Disassembling the HP DSDT (`HPQOEM 88D1`, rev 2) with `iasl -d` reveals
>>> a firmware bug in `\_SB_.TPM_.STRT`, which is invoked by `\_SB_.TPM_._DSM`
>>> for TCG TPM 2.0 ACPI Start Method UUID `6bbf6cab-5463-4714-b7cd-f0203c0368d4`
>>> (`crb_acpi_start_guid`):
>>>
>>> 1. At root scope (line 143):
>>>          Name (FIRT, One)
>>>
>>> 2. Inside `\_SB_.TPM_.STRT` (lines 5935-5994):
>>>          Method (STRT, 3, Serialized)
>>>          {
>>>              If ((FIRT == One))
>>>              {
>>>                  Sleep (0xFA)
>>>                  Sleep (0xFA)
>>>              }
>>>
>>>              OperationRegion (TPMR, SystemMemory, FTPM, 0x1000)
>>>              Field (TPMR, AnyAcc, NoLock, Preserve)
>>>              {
>>>                  Offset (0x04),
>>>                  FERR,   32,
>>>                  Offset (0x0C),
>>>                  BEGN,   32
>>>              }
>>>
>>>              Name (TIMR, Zero)
>>>              If ((ToInteger (Arg0) != Zero)){}
>>>              Switch (ToInteger (Arg1))
>>>              {
>>>                  Case (Zero)
>>>                  {
>>>                      Return (Buffer (One) { 0x03 })
>>>                  }
>>>                  Case (One)
>>>                  {
>>>                      TIMR = Zero
>>>                      If ((AMDT == One))
>>>                      {
>>>                          While (((BEGN == One) && (TIMR < 0x0200)))
>>>                          {
>>>                              If ((BEGN == One))
>>>                              {
>>>                                  Sleep (One)
>>>                                  TIMR++
>>>                              }
>>>                          }
>>>                      }
>>>                      ...
>>>                      Return (Zero)
>>>                  }
>>>              }
>>>              Return (One)
>>>          }
>>>
>>> 3. Inside `SWAK` and `OWAK` (both called during `_WAK` on S3/S4 resume):
>>>          Method (SWAK, 1, NotSerialized) { FIRT = Zero; ... }
>>>          Method (OWAK, 1, Serialized)    { FIRT = One;  ... }
>>>
>>> Two firmware bugs combine here:
>>> - `STRT` sleeps `2 * 250 ms = 500 ms` whenever `FIRT == One`, and NEVER
>>>     resets `FIRT = Zero`.
>>> - Even after S3/S4 suspend/resume, `_WAK` runs `SWAK` (`FIRT = Zero`)
>>>     followed by `WAK_ -> OWAK` (`FIRT = One`), leaving `FIRT` permanently
>>>     stuck at `One`.
>>>
>>> Because `crb_send()` in `drivers/char/tpm/tpm_crb.c` calls
>>> `crb_do_acpi_start()` on every TPM command when `priv->sm` is
>>> `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD` (8) or
>>> `ACPI_TPM2_START_METHOD` (2),
>>> every TPM2 command hits the unconditional 500 ms sleep (~506-508 ms with
>>> timer slack).
>>>
>>> Note that in the `AMDT == One` path of `STRT`, the ACPI Start method
>>> does not even trigger command execution: `crb_send()` has already
>>> written `CRB_START_INVOKE` (1) to `ctrl_start` (`BEGN`), and `STRT` only
>>> polls `BEGN` waiting for completion—which `tpm_transmit()` already does
>>> via `crb_status()`.
>>>
>>> Verification
>>> ------------
>>> Loading an initrd ACPI SSDT override that clears `\FIRT = Zero` at early
>>> boot (and in `\_SB_.TPM_._PS0` on resume) completely eliminates the
>>> delay:
>>>
>>>     Metric                                    Before     After
>>>     ----------------------------------------  ---------  --------
>>>     tpm_crb_acpi probe                        2018 ms     ~10 ms
>>>     IMA boot aggregate (11 cmds)              5566 ms      17 ms
>>>     systemd-pcrmachine + tpm2-setup-early    20213 ms      83 ms
>>>     systemd-pcrproduct + tpm2-setup          14728 ms      59 ms
>>>     systemd-pcrphase-sysinit                  4565 ms      34 ms
>>>     systemd-pcrlogin@1000                     4064 ms      52 ms
>>>     24x /sys/class/tpm/tpm0/pcr-sha256/*    ~12168 ms     45.8 ms (1.91
>>> ms/cmd avg)
>>>
>>> Userspace boot time dropped from >50 s to 3.61 s with TPM 2.0 active.
>>>
>>> Suggested Kernel Fix
>>> --------------------
>>> An initrd ACPI SSDT works as a local workaround, but is blocked when
>>> UEFI Secure Boot kernel lockdown (`CONFIG_LOCK_DOWN_IN_EFI_SECURE_BOOT`)
>>> is enabled.
>>>
>>> In `drivers/char/tpm/tpm_crb.c`, a DMI quirk (matching `DMI_SYS_VENDOR`
>>> "HP" and `DMI_BOARD_NAME` "88D1", or more generally checking whether
>>> skipping `crb_do_acpi_start()` is appropriate on affected AMD fTPM
>>> platforms reporting `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD`) that
>>> skips calling `crb_do_acpi_start()` in `crb_send()` — while preserving
>>> `tpm_crb_has_idle()` behavior so `crb_cmd_ready`/`crb_go_idle` are not
>>> unexpectedly enabled — would fix this permanently across all Linux
>>> distributions and under Secure Boot lockdown.
>>>
>>> I am happy to provide full `acpidump` / `TPM2` table dumps,
>>> `tpm2_getcap properties-fixed` output, or test any proposed kernel patch
>>> on this hardware.
>>>
>>> Best regards,
>>> Nasrollah Hilmi
>>>
>>> TPM2 ACPI table (hex):
>>>    54 50 4d 32 4c 00 00 00 04 08 48 50 51 4f 45 4d
>>>    38 38 44 31 20 20 20 20 01 00 00 00 48 50 20 20
>>>    00 00 00 00 00 00 00 00 10 05 21 fd 00 00 00 00
>>>    02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>>>    00 00 01 00 00 c0 d1 b6 00 00 00 00
>>>
>>> tpm2_getcap properties-fixed:
>>> TPM2_PT_MANUFACTURER:
>>>     raw: 0x414D4400
>>> --
>>> TPM2_PT_VENDOR_STRING_1:
>>>     raw: 0x414D4400
>>> --
>>> TPM2_PT_VENDOR_STRING_2:
>>>     raw: 0x0
>>> --
>>> TPM2_PT_VENDOR_STRING_3:
>>>     raw: 0x0
>>> --
>>> TPM2_PT_VENDOR_STRING_4:
>>>     raw: 0x0
>>> --
>>> TPM2_PT_FIRMWARE_VERSION_1:
>>>     raw: 0x3005D
>>> TPM2_PT_FIRMWARE_VERSION_2:
>>>     raw: 0x20005
>>
>> Can you please open up a kernel bugzilla and attach full acpidump.
>>
>> Also; please have a try with this debugging patch.  I'm not sure we really
>> want to do this, but it would be good to confirm your purported root cause.
>>
>> Thanks,
> 
>>  From a974176207c04c060035de1fdc8df34728d705fb Mon Sep 17 00:00:00 2001
>> From: Mario Limonciello <mario.limonciello@amd.com>
>> Date: Mon, 7 Dec 2026 15:49:41 -0600
>> Subject: [PATCH] tpm_crb: Skip the redundant ACPI start method on AMD fTPMs
>>
>> For MSFT0101 devices crb_send() already writes CRB_START_INVOKE to
>> ctrl_start itself, and then additionally evaluates the ACPI start _DSM
>> when the TPM2 table advertises ACPI_TPM2_START_METHOD. On AMD fTPMs the
>> firmware's start method does not trigger anything; it at most polls the
>> same ctrl_start register that tpm_transmit() already polls for
>> completion.
>>
>> Some firmware makes that call expensive. On an HP OMEN 15-en1xxx
>> (board 88D1, BIOS F.30) the method sleeps 2 x 250ms whenever a global
>> flag is set, which is never cleared, so every TPM command takes about
>> 500ms. A boot issues dozens of commands, adding roughly a minute to
>> boot and several seconds to shutdown. Overriding the table with an
>> SSDT is not an option with Secure Boot lockdown.
>>
>> Other AMD firmware confirms the method is not needed: an Insyde-based
>> Ryzen 7640U platform reports start method 2 and its start _DSM merely
>> returns success, while the TPM works with only the direct CRB start.
>>
>> Skip the ACPI start on AMD CPUs for MSFT0101 devices that report
>> ACPI_TPM2_START_METHOD. The decision is made once at probe time and
>> covers both crb_send() and crb_cancel().
>>
>> Reported-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
>> Cc: Jarkko Sakkinen <jarkko@kernel.org>
>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>> ---
>>   drivers/char/tpm/tpm_crb.c | 24 ++++++++++++++++++++++++
>>   1 file changed, 24 insertions(+)
>>
>> diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.c
>> index 46cd753c0cab3..6cb8dea3a2340 100644
>> --- a/drivers/char/tpm/tpm_crb.c
>> +++ b/drivers/char/tpm/tpm_crb.c
>> @@ -104,6 +104,7 @@ struct crb_priv {
>>   	u32 __iomem *pluton_reply_addr;
>>   	u8 ffa_flags;
>>   	u8 ffa_attributes;
>> +	bool skip_acpi_start;
>>   };
>>   
>>   struct tpm2_crb_smc {
>> @@ -395,11 +396,33 @@ static int crb_recv(struct tpm_chip *chip, u8 *buf, size_t count)
>>   	return expected;
>>   }
>>   
>> +/*
>> + * On AMD fTPMs (MSFT0101) the CRB start register is always written directly
>> + * by crb_send(), and the firmware's ACPI start method only polls that same
>> + * register for completion, which tpm_transmit() does anyway. Some firmware
>> + * additionally sleeps unconditionally in the method, costing ~500ms per
>> + * command. Don't call it there.
>> + */
> 
> Could be shorter. E.g., even if the last sentence did not exist, we
> still would get this. Trim this paragraph a bit overall, if by any means
> possible.
> 
>> +static bool crb_skip_acpi_start(struct crb_priv *priv)
>> +{
>> +#ifdef CONFIG_X86
>> +	return boot_cpu_data.x86_vendor == X86_VENDOR_AMD &&
>> +	       !strcmp(priv->hid, "MSFT0101") &&
>> +	       priv->sm == ACPI_TPM2_START_METHOD;
>> +#else
>> +	return false;
>> +#endif
>> +}
>> +
>>   static int crb_do_acpi_start(struct tpm_chip *chip)
>>   {
>> +	struct crb_priv *priv = dev_get_drvdata(&chip->dev);
>>   	union acpi_object *obj;
>>   	int rc;
>>   
>> +	if (priv->skip_acpi_start)
>> +		return 0;
>> +
>>   	obj = acpi_evaluate_dsm(chip->acpi_dev_handle,
>>   				&crb_acpi_start_guid,
>>   				CRB_ACPI_START_REVISION_ID,
>> @@ -872,6 +895,7 @@ static int crb_acpi_probe(struct platform_device *pdev)
>>   
>>   	priv->sm = sm;
>>   	priv->hid = acpi_device_hid(device);
>> +	priv->skip_acpi_start = crb_skip_acpi_start(priv);
>>   
>>   	rc = crb_map_io(dev, priv, buf);
>>   	if (rc)
>> -- 
>> 2.43.0
>>
> 
> With a quick skim looks ok'ish. Just pre-approving in the sense that if
> this turns out to be a resolving fix, then sending this won't completely
> overturn the implementation.
> 

Thanks, yeah I didn't want to fight with the LLM too much on commentary 
detail while we're in a debugging phase.  The commit text is also quite 
heavy.

If we do go forward with this approach I'll trim it all up.

